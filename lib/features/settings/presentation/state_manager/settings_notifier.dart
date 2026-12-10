import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/di/di.dart';
import 'package:notice_101/features/settings/domain/entities/app_settings.dart';

final settingsProvider = NotifierProvider<SettingsNotifier, AppSettings>(
  SettingsNotifier.new,
);

class SettingsNotifier extends Notifier<AppSettings> {
  // The controls keep showing the last saved value while a write is pending.
  bool _savingTheme = false;
  bool _savingLocale = false;

  @override
  AppSettings build() => ref.watch(getSettingsUseCaseProvider)();

  Future<bool> setThemeMode(ThemeMode themeMode) async {
    if (_savingTheme || themeMode == state.themeMode) return true;
    _savingTheme = true;
    try {
      final saved = await ref.read(setThemeModeUseCaseProvider)(themeMode);
      if (saved && ref.mounted) {
        state = (themeMode: themeMode, locale: state.locale);
      }
      return saved;
    } finally {
      _savingTheme = false;
    }
  }

  Future<bool> toggleLocale(Locale currentLocale) {
    final locale = state.locale ?? currentLocale;
    return setLocale(locale == englishLocale ? bengaliLocale : englishLocale);
  }

  Future<bool> setLocale(Locale locale) async {
    if (_savingLocale || locale == state.locale) return true;
    _savingLocale = true;
    try {
      final saved = await ref.read(setLocaleUseCaseProvider)(locale);
      if (saved && ref.mounted) {
        state = (themeMode: state.themeMode, locale: locale);
      }
      return saved;
    } finally {
      _savingLocale = false;
    }
  }
}
