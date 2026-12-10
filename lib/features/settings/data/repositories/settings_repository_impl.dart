import 'package:material_ui/material_ui.dart';
import 'package:notice_101/features/settings/data/sources/local_settings_source.dart';
import 'package:notice_101/features/settings/domain/entities/app_settings.dart';
import 'package:notice_101/features/settings/domain/repositories/settings_repository.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  const SettingsRepositoryImpl(this._localSource);

  final LocalSettingsSource _localSource;

  @override
  AppSettings getSettings() => _localSource.getSettings();

  @override
  Future<bool> saveThemeMode(ThemeMode themeMode) =>
      _localSource.saveThemeMode(themeMode);

  @override
  Future<bool> saveLocale(Locale locale) => _localSource.saveLocale(locale);
}
