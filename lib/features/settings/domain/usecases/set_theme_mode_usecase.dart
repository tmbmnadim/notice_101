import 'package:material_ui/material_ui.dart';
import 'package:notice_101/features/settings/domain/repositories/settings_repository.dart';

class SetThemeModeUseCase {
  const SetThemeModeUseCase(this._repository);

  final SettingsRepository _repository;

  Future<bool> call(ThemeMode themeMode) => _repository.saveThemeMode(themeMode);
}
