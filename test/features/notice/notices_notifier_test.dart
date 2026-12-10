import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/di/di.dart';
import 'package:notice_101/features/notice/domain/entities/notice.dart';
import 'package:notice_101/features/notice/domain/entities/notice_category.dart';
import 'package:notice_101/features/notice/domain/entities/notice_filter.dart';
import 'package:notice_101/features/notice/domain/failures/notice_exception.dart';
import 'package:notice_101/features/notice/domain/repositories/notice_repository.dart';
import 'package:notice_101/features/notice/presentation/state_manager/notices_notifier.dart';
import 'package:notice_101/features/notice/presentation/state_manager/notices_state.dart';

Notice _notice(String id, {required bool isRead}) => Notice(
  id: id,
  category: NoticeCategory.general,
  titleEn: 'Title $id',
  titleBn: 'শিরোনাম $id',
  bodyEn: 'Body $id',
  bodyBn: 'বিবরণ $id',
  publishedAt: DateTime.utc(2026, 12, 10),
  isRead: isRead,
);

class _FakeRepository implements NoticeRepository {
  List<Notice> notices = [
    _notice('n_1', isRead: false),
    _notice('n_2', isRead: true),
    _notice('n_3', isRead: false),
  ];
  NoticeFailure? failWith;

  /// Notices whose save fails even when [failWith] is null.
  final Set<String> failIds = {};

  /// When set, loading waits for this before finishing.
  Completer<void>? loadHold;

  /// When set, save calls wait for this before finishing.
  Completer<void>? hold;
  final List<String> markedRead = [];
  int markAllCalls = 0;

  @override
  Future<List<Notice>> getNotices({
    NoticeFilter filter = NoticeFilter.all,
  }) async {
    await loadHold?.future;
    if (failWith != null) throw NoticeException(failWith!);
    return notices;
  }

  @override
  Future<void> markAsRead(String noticeId) async {
    markedRead.add(noticeId);
    await hold?.future;
    if (failWith != null) throw NoticeException(failWith!);
    if (failIds.contains(noticeId)) {
      throw const NoticeException(NoticeFailure.server);
    }
  }

  @override
  Future<int> markAllAsRead() async {
    markAllCalls++;
    await hold?.future;
    if (failWith != null) throw NoticeException(failWith!);
    return notices.where((n) => !n.isRead).length;
  }
}

Future<
  ({
    ProviderContainer container,
    _FakeRepository repo,
    NoticesNotifier notifier,
  })
>
_setUp({void Function(_FakeRepository repo)? configure}) async {
  final repo = _FakeRepository();
  configure?.call(repo);
  final container = ProviderContainer(
    overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
  );
  addTearDown(container.dispose);
  // Keep the provider alive and give the test a handle on it.
  container.listen(noticesProvider, (_, _) {});
  final notifier = container.read(noticesProvider.notifier);
  // The notifier loads by itself when it is first read. Wait for that, so
  // each test starts from a finished first load.
  await pumpEventQueue();
  return (container: container, repo: repo, notifier: notifier);
}

List<bool> _readFlags(ProviderContainer c) =>
    (c.read(noticesProvider) as NoticesLoaded).notices
        .map((n) => n.isRead)
        .toList();

void main() {
  test('loads by itself when first read, starting in loading', () async {
    final s = await _setUp(configure: (repo) => repo.loadHold = Completer());
    expect(s.container.read(noticesProvider), const NoticesLoading());

    s.repo.loadHold!.complete();
    await pumpEventQueue();

    expect(s.container.read(noticesProvider), isA<NoticesLoaded>());
    expect(_readFlags(s.container), [false, true, false]);
  });

  test(
    'a failed first load is an error state, and Retry loads again',
    () async {
      final s = await _setUp(
        configure: (repo) => repo.failWith = NoticeFailure.network,
      );
      expect(
        s.container.read(noticesProvider),
        const NoticesError(NoticeFailure.network),
      );

      s.repo.failWith = null;
      final retry = s.notifier.loadNotices();
      expect(s.container.read(noticesProvider), const NoticesLoading());
      await retry;
      expect(s.container.read(noticesProvider), isA<NoticesLoaded>());
    },
  );

  test('loading again can fail too', () async {
    final s = await _setUp();
    s.repo.failWith = NoticeFailure.network;

    await s.notifier.loadNotices();

    expect(
      s.container.read(noticesProvider),
      const NoticesError(NoticeFailure.network),
    );

    // Retry works once the connection is back.
    s.repo.failWith = null;
    await s.notifier.loadNotices();
    expect(s.container.read(noticesProvider), isA<NoticesLoaded>());
  });

  group('refresh', () {
    test('keeps the list when refreshing fails', () async {
      final s = await _setUp();
      await s.notifier.loadNotices();
      s.repo.failWith = NoticeFailure.server;

      final ok = await s.notifier.refresh();

      expect(ok, isFalse);
      expect(_readFlags(s.container), [false, true, false]);
    });

    test('replaces the list on success', () async {
      final s = await _setUp();
      await s.notifier.loadNotices();
      s.repo.notices = [_notice('n_9', isRead: false)];

      expect(await s.notifier.refresh(), isTrue);
      expect(
        (s.container.read(noticesProvider) as NoticesLoaded).notices.single.id,
        'n_9',
      );
    });

    test('with no list yet it loads normally', () async {
      final s = await _setUp(
        configure: (repo) => repo.failWith = NoticeFailure.network,
      );
      expect(s.container.read(noticesProvider), isA<NoticesError>());

      s.repo.failWith = null;
      expect(await s.notifier.refresh(), isTrue);
      expect(s.container.read(noticesProvider), isA<NoticesLoaded>());
    });
  });

  group('markAsRead', () {
    test('is read on screen before the save finishes', () async {
      final s = await _setUp();
      await s.notifier.loadNotices();
      s.repo.hold = Completer<void>();

      final future = s.notifier.markAsRead('n_1');

      expect(_readFlags(s.container), [true, true, false]);
      expect(s.notifier.isPending('n_1'), isTrue);
      s.repo.hold!.complete();
      expect(await future, isTrue);
      expect(s.notifier.isPending('n_1'), isFalse);
      expect(_readFlags(s.container), [true, true, false]);
    });

    test('rolls back to unread when saving fails', () async {
      final s = await _setUp();
      await s.notifier.loadNotices();
      s.repo.failWith = NoticeFailure.server;

      final ok = await s.notifier.markAsRead('n_1');

      expect(ok, isFalse);
      expect(_readFlags(s.container), [false, true, false]);
      expect(s.notifier.isPending('n_1'), isFalse);

      // Retry after the failure.
      s.repo.failWith = null;
      expect(await s.notifier.markAsRead('n_1'), isTrue);
      expect(_readFlags(s.container), [true, true, false]);
    });

    test('a second tap while saving is ignored', () async {
      final s = await _setUp();
      await s.notifier.loadNotices();
      s.repo.hold = Completer<void>();

      final first = s.notifier.markAsRead('n_1');
      final second = s.notifier.markAsRead('n_1');
      s.repo.hold!.complete();
      await Future.wait([first, second]);

      expect(s.repo.markedRead, ['n_1']);
    });

    test('an already read notice makes no request', () async {
      final s = await _setUp();
      await s.notifier.loadNotices();

      expect(await s.notifier.markAsRead('n_2'), isTrue);

      expect(s.repo.markedRead, isEmpty);
    });

    test('a failure only undoes its own notice', () async {
      final s = await _setUp();
      await s.notifier.loadNotices();
      s.repo.hold = Completer<void>();
      s.repo.failIds.add('n_1');

      final first = s.notifier.markAsRead('n_1');
      final second = s.notifier.markAsRead('n_3');
      expect(_readFlags(s.container), [true, true, true]);
      s.repo.hold!.complete();

      expect(await first, isFalse);
      expect(await second, isTrue);
      expect(_readFlags(s.container), [false, true, true]);
    });
  });

  group('markAllAsRead', () {
    test('marks everything read at once', () async {
      final s = await _setUp();
      await s.notifier.loadNotices();
      s.repo.hold = Completer<void>();

      final future = s.notifier.markAllAsRead();

      expect(_readFlags(s.container), [true, true, true]);
      s.repo.hold!.complete();
      expect(await future, isTrue);
    });

    test('rolls back only the notices it changed', () async {
      final s = await _setUp();
      await s.notifier.loadNotices();
      s.repo.failWith = NoticeFailure.server;

      final ok = await s.notifier.markAllAsRead();

      expect(ok, isFalse);
      // n_2 was already read before, so it stays read.
      expect(_readFlags(s.container), [false, true, false]);
    });

    test('a second tap while saving is ignored', () async {
      final s = await _setUp();
      await s.notifier.loadNotices();
      s.repo.hold = Completer<void>();

      final first = s.notifier.markAllAsRead();
      final second = s.notifier.markAllAsRead();
      s.repo.hold!.complete();
      await Future.wait([first, second]);

      expect(s.repo.markAllCalls, 1);
    });

    test('nothing unread makes no request', () async {
      final s = await _setUp();
      s.repo.notices = [_notice('n_1', isRead: true)];
      await s.notifier.loadNotices();

      expect(await s.notifier.markAllAsRead(), isTrue);
      expect(s.repo.markAllCalls, 0);
    });

    test('single taps are ignored while marking all', () async {
      final s = await _setUp();
      await s.notifier.loadNotices();
      s.repo.hold = Completer<void>();

      final all = s.notifier.markAllAsRead();
      await s.notifier.markAsRead('n_1');
      s.repo.hold!.complete();
      await all;

      expect(s.repo.markedRead, isEmpty);
    });
  });
}
