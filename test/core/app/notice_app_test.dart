import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/app/notice_app.dart';
import 'package:notice_101/core/di/di.dart';
import 'package:notice_101/core/theme/theme_context_x.dart';
import 'package:notice_101/features/notice/domain/entities/notice.dart';
import 'package:notice_101/features/notice/domain/entities/notice_filter.dart';
import 'package:notice_101/features/notice/domain/repositories/notice_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/file_asset_loader.dart';

/// A repository with no notices, so the app can start without the mock API.
class _EmptyRepository implements NoticeRepository {
  @override
  Future<List<Notice>> getNotices({
    NoticeFilter filter = NoticeFilter.all,
  }) async => [];

  @override
  Future<void> markAsRead(String noticeId) async {}

  @override
  Future<int> markAllAsRead() async => 0;
}

Future<void> _pumpApp(
  WidgetTester tester,
  Locale locale, {
  bool resetPreferences = true,
}) async {
  if (resetPreferences) SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  await tester.pumpWidget(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('bn', 'BD')],
      path: 'assets/translations',
      assetLoader: const FileAssetLoader(),
      fallbackLocale: const Locale('en'),
      startLocale: locale,
      useOnlyLangCode: false,
      saveLocale: false,
      child: ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          noticeRepositoryProvider.overrideWithValue(_EmptyRepository()),
        ],
        child: const NoticeApp(),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    GoogleFonts.config.allowRuntimeFetching = false;
    await EasyLocalization.ensureInitialized();
  });

  testWidgets('shows the English title and applies theme tokens', (
    tester,
  ) async {
    await _pumpApp(tester, const Locale('en'));

    expect(find.text('Notices'), findsOneWidget);
    final context = tester.element(find.text('Notices'));
    expect(context.spacing.lg, 16);
    expect(context.noticeColors.accent, isNotNull);
  });

  testWidgets('shows the Bangla title', (tester) async {
    await _pumpApp(tester, const Locale('bn', 'BD'));

    expect(find.text('নোটিশ'), findsOneWidget);
  });

  testWidgets('restores the theme and language selected in the app', (
    tester,
  ) async {
    const english = Locale('en');
    await _pumpApp(tester, english);

    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.dark,
    );

    await tester.tap(find.byIcon(Icons.more_vert));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bengali'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).locale,
      const Locale('bn', 'BD'),
    );

    await tester.pumpWidget(const SizedBox.shrink());
    await _pumpApp(tester, english, resetPreferences: false);

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);
    expect(app.locale, const Locale('bn', 'BD'));
  });
}
