import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_color_schemes.dart';
import 'package:notice_101/core/theme/app_tokens.dart';
import 'package:notice_101/core/theme/app_typography.dart';
import 'package:notice_101/core/theme/notice_colors.dart';

abstract final class AppTheme {
  static ThemeData light(Locale locale) =>
      _build(AppColorSchemes.light, NoticeColors.light, locale);

  static ThemeData dark(Locale locale) =>
      _build(AppColorSchemes.dark, NoticeColors.dark, locale);

  static ThemeData _build(
    ColorScheme scheme,
    NoticeColors noticeColors,
    Locale locale,
  ) {
    const tokens = AppTokens();
    final textTheme = AppTypography.textTheme(locale);
    final minTouch = Size(tokens.sizes.minTouch, tokens.sizes.minTouch);

    return ThemeData(
      useMaterial3: true,
      brightness: scheme.brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      textTheme: textTheme,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      extensions: <ThemeExtension<dynamic>>[tokens, noticeColors],
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: scheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(tokens.radii.lg),
          side: BorderSide(color: scheme.outlineVariant),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: scheme.surface,
        selectedColor: scheme.primary,
        checkmarkColor: scheme.onPrimary,
        showCheckmark: true,
        side: BorderSide(color: scheme.outline),
        shape: const StadiumBorder(),
        labelStyle: textTheme.labelLarge?.copyWith(color: scheme.onSurface),
        secondaryLabelStyle: textTheme.labelLarge?.copyWith(
          color: scheme.onPrimary,
        ),
        padding: EdgeInsets.symmetric(horizontal: tokens.spacing.xs),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          minimumSize: minTouch,
          textStyle: textTheme.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: scheme.primary,
          minimumSize: minTouch,
          textStyle: textTheme.labelLarge,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: scheme.inverseSurface,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: scheme.onInverseSurface,
        ),
        actionTextColor: noticeColors.snackbarAction,
        insetPadding: EdgeInsets.all(tokens.spacing.lg),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(tokens.radii.md),
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: noticeColors.accent,
      ),
    );
  }
}
