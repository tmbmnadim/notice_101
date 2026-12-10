import 'package:material_ui/material_ui.dart';
import 'package:notice_101/features/settings/domain/entities/app_settings.dart';
import 'package:notice_101/features/settings/domain/repositories/settings_repository.dart';

class SetLocaleUseCase {
  const SetLocaleUseCase(this._repository);

  final SettingsRepository _repository;

  Future<bool> call(Locale locale) {
    if (!settingsLocales.contains(locale)) {
      throw ArgumentError.value(locale, 'locale', 'Unsupported app locale');
    }
    return _repository.saveLocale(locale);
  }
}
