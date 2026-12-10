import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notice/data/repositories/notice_repository_impl.dart';
import 'package:notice_101/features/notice/data/sources/notice_source.dart';
import 'package:notice_101/features/notice/data/sources/notices_local_source.dart';
import 'package:notice_101/features/notice/domain/entities/notice_filter.dart';
import 'package:notice_101/features/notice/domain/failures/notice_exception.dart';
import 'package:notice_101/features/notice/domain/usecases/get_notices_usecase.dart';
import 'package:notice_101/features/notice/domain/usecases/mark_all_notices_as_read_usecase.dart';
import 'package:notice_101/features/notice/domain/usecases/mark_notice_as_read_usecase.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A server that answers instantly, unlike the app's mock (5 s delay).
class _FakeServer implements HttpClientAdapter {
  _FakeServer()
    : notices = [
        _json('n_1', isRead: false),
        _json('n_2', isRead: true),
        _json('n_3', isRead: false),
      ];

  final List<Map<String, dynamic>> notices;
  Object? failWith;
  final List<String> requests = [];

  static Map<String, dynamic> _json(String id, {required bool isRead}) => {
    'id': id,
    'category': 'general',
    'title_en': 'Title $id',
    'title_bn': 'শিরোনাম $id',
    'body_en': 'Body $id',
    'body_bn': 'বিবরণ $id',
    'published_at': '2026-12-10T09:45:00Z',
    'is_read': isRead,
  };

  ResponseBody _ok(Object data) => ResponseBody.fromString(
    jsonEncode(data),
    200,
    headers: {
      Headers.contentTypeHeader: ['application/json'],
    },
  );

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add('${options.method} ${options.uri.path}');
    if (failWith case final Object failure) {
      if (failure is DioException) {
        throw DioException(requestOptions: options, type: failure.type);
      }
      return ResponseBody.fromString('{}', 500);
    }

    final path = options.path;
    if (options.method == 'GET' && path == '/notices') {
      final unreadOnly = options.queryParameters['filter'] == 'unread';
      return _ok({
        'server_time': '2026-12-10T10:00:00Z',
        'notices': [
          for (final n in notices)
            if (!unreadOnly || n['is_read'] == false) n,
        ],
      });
    }
    if (options.method == 'POST' && path == '/notices/read-all') {
      var updated = 0;
      for (final n in notices) {
        if (n['is_read'] != true) {
          n['is_read'] = true;
          updated++;
        }
      }
      return _ok({'updated': updated});
    }
    if (options.method == 'POST' && path.endsWith('/read')) {
      final id = path.split('/')[2];
      notices.firstWhere((n) => n['id'] == id)['is_read'] = true;
      return _ok({'id': id, 'is_read': true});
    }
    return ResponseBody.fromString('{}', 404);
  }

  @override
  void close({bool force = false}) {}
}

Future<
  ({
    _FakeServer server,
    SharedPreferences prefs,
    NoticeRepositoryImpl repository,
  })
>
_setUp([Map<String, Object> savedPrefs = const {}]) async {
  SharedPreferences.setMockInitialValues(savedPrefs);
  final prefs = await SharedPreferences.getInstance();
  final server = _FakeServer();
  final repository = NoticeRepositoryImpl(
    NoticeDummyDataSource(
      Dio(BaseOptions(baseUrl: 'https://mock.local'))
        ..httpClientAdapter = server,
    ),
    NoticesLocalSource(prefs),
  );
  return (server: server, prefs: prefs, repository: repository);
}

Map<String, dynamic> _saved(SharedPreferences prefs) =>
    jsonDecode(prefs.getString('notice_read_state')!) as Map<String, dynamic>;

void main() {
  group('getNotices', () {
    test('keeps the server read flags when nothing is saved', () async {
      final s = await _setUp();

      final notices = await s.repository.getNotices();

      expect(notices.map((n) => n.isRead), [false, true, false]);
    });

    test('overrides is_read with the saved read state', () async {
      final s = await _setUp({
        'notice_read_state': jsonEncode({'n_1': true}),
      });

      final notices = await s.repository.getNotices();

      expect(notices.map((n) => n.isRead), [true, true, false]);
    });

    test('unread filter drops notices that are read on the device', () async {
      final s = await _setUp({
        'notice_read_state': jsonEncode({'n_1': true}),
      });

      final notices = await s.repository.getNotices(
        filter: NoticeFilter.unread,
      );

      expect(notices.map((n) => n.id), ['n_3']);
      expect(s.server.requests, ['GET /notices']);
    });

    test('a damaged saved value is ignored', () async {
      final s = await _setUp({'notice_read_state': '{not json'});

      final notices = await s.repository.getNotices();

      expect(notices.map((n) => n.isRead), [false, true, false]);
    });

    test('network and server errors become NoticeException', () async {
      final s = await _setUp();

      s.server.failWith = DioException(
        requestOptions: RequestOptions(),
        type: DioExceptionType.connectionError,
      );
      await expectLater(
        s.repository.getNotices(),
        throwsA(
          isA<NoticeException>().having(
            (e) => e.failure,
            'failure',
            NoticeFailure.network,
          ),
        ),
      );

      s.server.failWith = 500;
      await expectLater(
        s.repository.getNotices(),
        throwsA(
          isA<NoticeException>().having(
            (e) => e.failure,
            'failure',
            NoticeFailure.server,
          ),
        ),
      );
    });
  });

  group('markAsRead', () {
    test('saves the notice id and survives an app restart', () async {
      final s = await _setUp();
      await s.repository.getNotices();

      await s.repository.markAsRead('n_3');

      expect(_saved(s.prefs), {'n_3': true});
      expect(s.server.requests, contains('POST /notices/n_3/read'));

      // New repository over the same prefs, and a server that forgot.
      final restarted = NoticeRepositoryImpl(
        NoticeDummyDataSource(
          Dio(BaseOptions(baseUrl: 'https://mock.local'))
            ..httpClientAdapter = _FakeServer(),
        ),
        NoticesLocalSource(s.prefs),
      );
      final notices = await restarted.getNotices();
      expect(notices.map((n) => n.isRead), [false, true, true]);
    });

    test('keeps earlier saved ids', () async {
      final s = await _setUp({
        'notice_read_state': jsonEncode({'n_1': true}),
      });

      await s.repository.markAsRead('n_3');

      expect(_saved(s.prefs), {'n_1': true, 'n_3': true});
    });

    test('saves nothing when the server call fails', () async {
      final s = await _setUp();
      s.server.failWith = 500;

      await expectLater(
        s.repository.markAsRead('n_3'),
        throwsA(isA<NoticeException>()),
      );

      expect(s.prefs.getString('notice_read_state'), isNull);
      s.server.failWith = null;
      final notices = await s.repository.getNotices();
      expect(notices.last.isRead, isFalse);
    });
  });

  group('markAllAsRead', () {
    test('saves every notice seen so far and returns the count', () async {
      final s = await _setUp();
      await s.repository.getNotices();

      final updated = await s.repository.markAllAsRead();

      expect(updated, 2);
      expect(_saved(s.prefs), {'n_1': true, 'n_2': true, 'n_3': true});
      final notices = await s.repository.getNotices();
      expect(notices.every((n) => n.isRead), isTrue);
    });

    test('before any fetch it only updates the server', () async {
      final s = await _setUp();

      final updated = await s.repository.markAllAsRead();

      expect(updated, 2);
      expect(s.prefs.getString('notice_read_state'), '{}');
    });

    test('saves nothing when the server call fails', () async {
      final s = await _setUp();
      await s.repository.getNotices();
      s.server.failWith = 500;

      await expectLater(
        s.repository.markAllAsRead(),
        throwsA(isA<NoticeException>()),
      );

      expect(s.prefs.getString('notice_read_state'), isNull);
    });
  });

  test('use cases call through to the repository', () async {
    final s = await _setUp();

    final notices = await GetNoticesUseCase(s.repository)();
    expect(notices, hasLength(3));

    await MarkNoticeAsReadUseCase(s.repository)('n_1');
    expect(_saved(s.prefs), {'n_1': true});

    final updated = await MarkAllNoticesAsReadUseCase(s.repository)();
    expect(updated, 1);
    expect(_saved(s.prefs), {'n_1': true, 'n_2': true, 'n_3': true});
  });
}
