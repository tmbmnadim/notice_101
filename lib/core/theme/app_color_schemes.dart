import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_palette.dart';

abstract final class AppColorSchemes {
  static final ColorScheme light =
      ColorScheme.fromSeed(
        seedColor: AppPalette.brandTeal,
        brightness: Brightness.light,
      ).copyWith(
        primary: AppPalette.primary,
        onPrimary: AppPalette.white,
        primaryContainer: AppPalette.paleTeal,
        onPrimaryContainer: AppPalette.ink,
        surface: AppPalette.white,
        onSurface: AppPalette.ink,
        onSurfaceVariant: AppPalette.subtitle,
        surfaceContainerLow: AppPalette.readSurface,
        outline: AppPalette.outline,
        outlineVariant: AppPalette.outlineVariant,
        error: AppPalette.brandRed,
        onError: AppPalette.white,
        errorContainer: AppPalette.errorContainer,
        onErrorContainer: AppPalette.errorText,
        inverseSurface: AppPalette.ink,
        onInverseSurface: AppPalette.white,
      );

  static final ColorScheme dark =
      ColorScheme.fromSeed(
        seedColor: AppPalette.brandTeal,
        brightness: Brightness.dark,
      ).copyWith(
        primary: AppPalette.darkPrimary,
        onPrimary: AppPalette.ink,
        primaryContainer: AppPalette.darkPrimaryContainer,
        onPrimaryContainer: AppPalette.darkPillText,
        surface: AppPalette.darkScaffold,
        onSurface: AppPalette.darkOnSurface,
        onSurfaceVariant: AppPalette.darkSubtitle,
        surfaceContainerLow: AppPalette.darkReadSurface,
        surfaceContainer: AppPalette.darkSurface,
        outline: AppPalette.darkOutline,
        outlineVariant: AppPalette.darkOutlineVariant,
        error: AppPalette.darkError,
        onError: AppPalette.ink,
        errorContainer: AppPalette.darkErrorContainer,
        onErrorContainer: AppPalette.darkError,
        inverseSurface: AppPalette.darkOnSurface,
        onInverseSurface: AppPalette.ink,
      );
}
