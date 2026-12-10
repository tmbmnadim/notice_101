import 'package:material_ui/material_ui.dart';
import 'package:notice_101/features/settings/domain/entities/app_settings.dart';

abstract interface class SettingsRepository {
  AppSettings getSettings();
  Future<bool> saveThemeMode(ThemeMode themeMode);
  Future<bool> saveLocale(Locale locale);
}
