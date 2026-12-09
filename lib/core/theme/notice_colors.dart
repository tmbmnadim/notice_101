import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_palette.dart';

/// Colours for the read / unread language that have no [ColorScheme] role.
///
/// Read items "fade back" through these tokens rather than an `Opacity`
/// widget, so read text always keeps at least 4.5:1 contrast.
@immutable
class NoticeColors extends ThemeExtension<NoticeColors> {
  const NoticeColors({
    required this.accent,
    required this.unreadSurface,
    required this.readSurface,
    required this.readTitle,
    required this.pillBackground,
    required this.pillText,
    required this.errorText,
    required this.snackbarAction,
  });

  /// Accent bar, unread dot, unread icon glyph, progress indicators.
  final Color accent;
  final Color unreadSurface;
  final Color readSurface;
  final Color readTitle;
  final Color pillBackground;
  final Color pillText;
  final Color errorText;
  final Color snackbarAction;

  static const NoticeColors light = NoticeColors(
    accent: AppPalette.brandTeal,
    unreadSurface: AppPalette.white,
    readSurface: AppPalette.readSurface,
    readTitle: AppPalette.readTitle,
    pillBackground: AppPalette.paleTeal,
    pillText: AppPalette.primary,
    errorText: AppPalette.errorText,
    snackbarAction: AppPalette.snackbarAction,
  );

  static const NoticeColors dark = NoticeColors(
    accent: AppPalette.darkPrimary,
    unreadSurface: AppPalette.darkSurface,
    readSurface: AppPalette.darkReadSurface,
    readTitle: AppPalette.darkReadTitle,
    pillBackground: AppPalette.darkPrimaryContainer,
    pillText: AppPalette.darkPillText,
    errorText: AppPalette.darkError,
    snackbarAction: AppPalette.darkSnackbarAction,
  );

  @override
  NoticeColors copyWith({
    Color? accent,
    Color? unreadSurface,
    Color? readSurface,
    Color? readTitle,
    Color? pillBackground,
    Color? pillText,
    Color? errorText,
    Color? snackbarAction,
  }) {
    return NoticeColors(
      accent: accent ?? this.accent,
      unreadSurface: unreadSurface ?? this.unreadSurface,
      readSurface: readSurface ?? this.readSurface,
      readTitle: readTitle ?? this.readTitle,
      pillBackground: pillBackground ?? this.pillBackground,
      pillText: pillText ?? this.pillText,
      errorText: errorText ?? this.errorText,
      snackbarAction: snackbarAction ?? this.snackbarAction,
    );
  }

  @override
  NoticeColors lerp(ThemeExtension<NoticeColors>? other, double t) {
    if (other is! NoticeColors) return this;
    return NoticeColors(
      accent: Color.lerp(accent, other.accent, t)!,
      unreadSurface: Color.lerp(unreadSurface, other.unreadSurface, t)!,
      readSurface: Color.lerp(readSurface, other.readSurface, t)!,
      readTitle: Color.lerp(readTitle, other.readTitle, t)!,
      pillBackground: Color.lerp(pillBackground, other.pillBackground, t)!,
      pillText: Color.lerp(pillText, other.pillText, t)!,
      errorText: Color.lerp(errorText, other.errorText, t)!,
      snackbarAction: Color.lerp(snackbarAction, other.snackbarAction, t)!,
    );
  }
}
