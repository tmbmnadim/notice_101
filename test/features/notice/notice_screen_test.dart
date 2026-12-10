import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/app/notice_app.dart';
import 'package:notice_101/core/di/di.dart';
import 'package:notice_101/features/notice/domain/entities/notice.dart';
import 'package:notice_101/features/notice/domain/entities/notice_category.dart';
import 'package:notice_101/features/notice/domain/entities/notice_filter.dart';
import 'package:notice_101/features/notice/domain/failures/notice_exception.dart';
import 'package:notice_101/features/notice/domain/repositories/notice_repository.dart';
import 'package:notice_101/features/notice/presentation/widgets/notice_card.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/file_asset_loader.dart';

Notice _notice(String id, NoticeCategory category, {required bool isRead}) =>
    Notice(
      id: id,
      category: category,
      titleEn: 'Title $id',
      titleBn: 'শিরোনাম $id',
      bodyEn: 'Body $id',
      bodyBn: 'বিবরণ $id',
      publishedAt: DateTime.now().toUtc().subtract(const Duration(hours: 2)),
      isRead: isRead,
    );

class _FakeRepository implements NoticeRepository {
  List<Notice> notices = [
    _notice('n_1', NoticeCategory.classes, isRead: false),
    _notice('n_2', NoticeCategory.general, isRead: true),
    _notice('n_3', NoticeCategory.exams, isRead: false),
  ];
  NoticeFailure? failWith;
  final Set<String> failIds = {};
  Completer<void>? loadHold;
  final List<String> markedRead = [];
  int loads = 0;

  @override
  Future<List<Notice>> getNotices({
    NoticeFilter filter = NoticeFilter.all,
  }) async {
    loads++;
    await loadHold?.future;
    if (failWith != null) throw NoticeException(failWith!);
    return notices;
  }

  @override
  Future<void> markAsRead(String noticeId) async {
    markedRead.add(noticeId);
    if (failIds.contains(noticeId)) {
      throw const NoticeException(NoticeFailure.server);
    }
  }

  @override
  Future<int> markAllAsRead() async {
    if (failWith != null) throw NoticeException(failWith!);
    return notices.where((n) => !n.isRead).length;
  }
}

Future<void> _pumpApp(
  WidgetTester tester,
  _FakeRepository repo, {
  Locale locale = const Locale('en'),
}) async {
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 2;
  addTearDown(tester.view.reset);

  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  await tester.pumpWidget(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('bn', 'BD')],
      path: 'assets/translations',
      assetLoader: const FileAssetLoader(),
      fallbackLocale: const Locale('en'),
      startLocale: locale,
      useOnlyLangCode: false,
      child: ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          noticeRepositoryProvider.overrideWithValue(repo),
        ],
        child: const NoticeApp(),
      ),
    ),
  );
}

Finder get _newLabels => find.text('New');

void main() {
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    GoogleFonts.config.allowRuntimeFetching = false;
    await EasyLocalization.ensureInitialized();
    await initializeDateFormatting();
  });

  testWidgets('shows skeletons while loading, then the notices', (
    tester,
  ) async {
    final repo = _FakeRepository()..loadHold = Completer();
    await _pumpApp(tester, repo);
    // The shimmer never settles, so pump a few frames by hand while the
    // router builds the screen.
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }

    // Skeletonizer draws bones over placeholder cards, with no real titles.
    expect(find.text('Placeholder notice title'), findsNWidgets(6));
    expect(find.text('Title n_1'), findsNothing);

    repo.loadHold!.complete();
    await tester.pumpAndSettle();

    expect(find.text('Placeholder notice title'), findsNothing);
    expect(find.text('Title n_1'), findsOneWidget);
    expect(find.byType(NoticeCard), findsNWidgets(3));
    expect(find.text('2 h ago · Classes'), findsOneWidget);
    // Two unread notices: a "New" label on each, and a 2 on the Unread chip.
    expect(_newLabels, findsNWidgets(2));
    expect(find.text('2'), findsOneWidget);
  });

  testWidgets('opening a notice marks it read and the unread count drops', (
    tester,
  ) async {
    final repo = _FakeRepository();
    await _pumpApp(tester, repo);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Title n_1'));
    await tester.pumpAndSettle();

    expect(find.text('Body n_1'), findsOneWidget);
    expect(repo.markedRead, ['n_1']);
    expect(_newLabels, findsOneWidget);
    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('a failed save rolls back and Retry saves it', (tester) async {
    final repo = _FakeRepository()..failIds.add('n_1');
    await _pumpApp(tester, repo);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Title n_1'));
    await tester.pumpAndSettle();

    expect(find.text("Couldn't mark as read"), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
    // Back to unread: both "New" labels again.
    expect(_newLabels, findsNWidgets(2));

    repo.failIds.clear();
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(_newLabels, findsOneWidget);
    expect(repo.markedRead, ['n_1', 'n_1']);
  });

  testWidgets('Mark all read clears the unread count and disables itself', (
    tester,
  ) async {
    final repo = _FakeRepository();
    await _pumpApp(tester, repo);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Mark all read'));
    await tester.pumpAndSettle();

    expect(_newLabels, findsNothing);
    final button = tester.widget<TextButton>(
      find.widgetWithText(TextButton, 'Mark all read'),
    );
    expect(button.onPressed, isNull);
  });

  testWidgets('a failed Mark all read rolls back with a Retry snackbar', (
    tester,
  ) async {
    final repo = _FakeRepository();
    await _pumpApp(tester, repo);
    await tester.pumpAndSettle();
    repo.failWith = NoticeFailure.server;

    await tester.tap(find.text('Mark all read'));
    await tester.pumpAndSettle();

    expect(find.text("Couldn't mark all as read"), findsOneWidget);
    expect(_newLabels, findsNWidgets(2));
  });

  testWidgets('a failed load shows the error view and Retry loads again', (
    tester,
  ) async {
    final repo = _FakeRepository()..failWith = NoticeFailure.network;
    await _pumpApp(tester, repo);
    await tester.pumpAndSettle();

    expect(find.text("Couldn't load notices"), findsOneWidget);
    expect(find.byType(NoticeCard), findsNothing);

    repo.failWith = null;
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(find.byType(NoticeCard), findsNWidgets(3));
  });

  testWidgets('an empty list shows the empty view', (tester) async {
    final repo = _FakeRepository()..notices = [];
    await _pumpApp(tester, repo);
    await tester.pumpAndSettle();

    expect(find.text('No notices yet'), findsOneWidget);
  });

  testWidgets('Unread filter: caught-up view when nothing is unread', (
    tester,
  ) async {
    final repo = _FakeRepository()
      ..notices = [_notice('n_2', NoticeCategory.general, isRead: true)];
    await _pumpApp(tester, repo);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Unread'));
    await tester.pumpAndSettle();

    expect(find.text("You're all caught up"), findsOneWidget);
    expect(find.byType(NoticeCard), findsNothing);

    await tester.tap(find.text('All'));
    await tester.pumpAndSettle();
    expect(find.byType(NoticeCard), findsOneWidget);
  });

  testWidgets('Unread filter keeps an opened notice in the list', (
    tester,
  ) async {
    final repo = _FakeRepository();
    await _pumpApp(tester, repo);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Unread'));
    await tester.pumpAndSettle();
    expect(find.byType(NoticeCard), findsNWidgets(2));

    await tester.tap(find.text('Title n_1'));
    await tester.pumpAndSettle();

    expect(find.byType(NoticeCard), findsNWidgets(2));
    expect(find.text('Body n_1'), findsOneWidget);
  });

  testWidgets('category chips filter the list', (tester) async {
    final repo = _FakeRepository();
    await _pumpApp(tester, repo);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Exams'));
    await tester.pumpAndSettle();

    expect(find.text('Title n_3'), findsOneWidget);
    expect(find.byType(NoticeCard), findsOneWidget);
  });

  testWidgets('pull to refresh reloads, and failure keeps the list', (
    tester,
  ) async {
    final repo = _FakeRepository();
    await _pumpApp(tester, repo);
    await tester.pumpAndSettle();
    expect(repo.loads, 1);

    await tester.fling(
      find.byType(CustomScrollView),
      const Offset(0, 400),
      1000,
    );
    await tester.pumpAndSettle();
    expect(repo.loads, 2);

    repo.failWith = NoticeFailure.network;
    await tester.fling(
      find.byType(CustomScrollView),
      const Offset(0, 400),
      1000,
    );
    await tester.pumpAndSettle();

    expect(find.text("Couldn't refresh"), findsOneWidget);
    expect(find.byType(NoticeCard), findsNWidgets(3));
  });

  testWidgets('shows Bangla text with Bangla digits', (tester) async {
    final repo = _FakeRepository();
    await _pumpApp(tester, repo, locale: const Locale('bn', 'BD'));
    await tester.pumpAndSettle();

    expect(find.text('শিরোনাম n_1'), findsOneWidget);
    expect(find.text('২ ঘণ্টা আগে · ক্লাস'), findsOneWidget);
    expect(find.text('২'), findsOneWidget);
  });
}
