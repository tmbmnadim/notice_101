import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:notice_101/core/app/notice_app.dart';
import 'package:notice_101/core/theme/theme_context_x.dart';

Future<void> _pumpApp(WidgetTester tester, Locale locale) async {
  await tester.pumpWidget(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('bn', 'BD')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      startLocale: locale,
      useOnlyLangCode: false,
      child: const ProviderScope(child: NoticeApp()),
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
}
