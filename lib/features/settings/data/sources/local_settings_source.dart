import 'package:material_ui/material_ui.dart';
import 'package:notice_101/features/settings/domain/entities/app_settings.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalSettingsSource {
  const LocalSettingsSource(this._preferences);

  static const _themeKey = 'settings.themeMode';
  static const _localeKey = 'settings.locale';

  final SharedPreferences _preferences;

  AppSettings getSettings() {
    final themeMode = switch (_preferences.get(_themeKey)) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
    final locale = switch (_preferences.get(_localeKey) ??
        _preferences.get('locale')) {
      'en' => englishLocale,
      'bn-BD' || 'bn_BD' => bengaliLocale,
      _ => null,
    };
    return (themeMode: themeMode, locale: locale);
  }

  Future<bool> saveThemeMode(ThemeMode themeMode) =>
      _preferences.setString(_themeKey, themeMode.name);

  Future<bool> saveLocale(Locale locale) =>
      _preferences.setString(_localeKey, locale.toLanguageTag());
}
