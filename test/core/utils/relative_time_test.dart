import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/utils/relative_time.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Pumps an app in [locale] and formats [published] against a fixed `now`.
/// Local `DateTime`s are used so the result doesn't depend on the machine's
/// time zone.
Future<String> _format(
  WidgetTester tester,
  Locale locale,
  DateTime published,
) async {
  late String result;
  await tester.pumpWidget(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('bn', 'BD')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      startLocale: locale,
      useOnlyLangCode: false,
      child: Builder(
        builder: (context) => MaterialApp(
          locale: context.locale,
          localizationsDelegates: [
            ...GlobalMaterialLocalizations.delegates,
            ...context.localizationDelegates,
          ],
          supportedLocales: context.supportedLocales,
          home: Builder(
            builder: (context) {
              result = formatRelativeTime(
                published,
                languageCode: context.locale.languageCode,
                now: DateTime(2026, 12, 10, 12),
              );
              return const SizedBox();
            },
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return result;
}

void main() {
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
    await initializeDateFormatting();
  });

  const en = Locale('en');
  const bn = Locale('bn', 'BD');

  testWidgets('English', (tester) async {
    expect(
      await _format(tester, en, DateTime(2026, 12, 10, 11, 59, 30)),
      'Just now',
    );
    expect(
      await _format(tester, en, DateTime(2026, 12, 10, 11, 55)),
      '5 min ago',
    );
    expect(await _format(tester, en, DateTime(2026, 12, 10, 10)), '2 h ago');
    expect(await _format(tester, en, DateTime(2026, 12, 9, 10)), 'Yesterday');
    // 7 Dec 2026 is a Monday.
    expect(await _format(tester, en, DateTime(2026, 12, 7, 9)), 'Mon');
    expect(await _format(tester, en, DateTime(2026, 11, 30, 9)), 'Nov 30');
  });

  testWidgets('Bangla uses Bangla digits and words', (tester) async {
    expect(
      await _format(tester, bn, DateTime(2026, 12, 10, 10)),
      '২ ঘণ্টা আগে',
    );
    expect(
      await _format(tester, bn, DateTime(2026, 12, 10, 11, 55)),
      '৫ মিনিট আগে',
    );
    expect(await _format(tester, bn, DateTime(2026, 12, 9, 10)), 'গতকাল');
  });
}
