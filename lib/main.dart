import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/app/notice_app.dart';
import 'package:notice_101/core/di/di.dart';
import 'package:notice_101/features/settings/domain/entities/app_settings.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  // Weekday and date names for the relative times on the cards.
  await initializeDateFormatting();
  final prefs = await SharedPreferences.getInstance();

  runApp(
    EasyLocalization(
      supportedLocales: settingsLocales,
      path: 'assets/translations',
      fallbackLocale: englishLocale,
      saveLocale: false,
      child: ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
        child: const NoticeApp(),
      ),
    ),
  );
}
