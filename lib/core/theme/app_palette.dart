import 'package:material_ui/material_ui.dart';

/// The only file in the app that contains raw colour values.
///
/// The brief's palette is #0891B2, #E6F6FA, #0F2530 and #E5484D. #0891B2 and
/// #E5484D are only ~3.7:1 against white, which is fine for icons and other
/// marks (3:1) but too low for text (4.5:1). Text and filled controls
/// therefore use the darker [primary] / [errorText] of the same hue.
abstract final class AppPalette {
  // Brand colours from the brief.
  static const Color brandTeal = Color(0xFF0891B2);
  static const Color paleTeal = Color(0xFFE6F6FA);
  static const Color ink = Color(0xFF0F2530);
  static const Color brandRed = Color(0xFFE5484D);

  // Light.
  static const Color primary = Color(0xFF0E7490);
  static const Color white = Color(0xFFFFFFFF);
  static const Color readSurface = Color(0xFFF5F9FA);
  static const Color readTitle = Color(0xFF4A5F69);
  static const Color subtitle = Color(0xFF5B6E77);
  static const Color outline = Color(0xFF7C8F98);
  static const Color outlineVariant = Color(0xFFD9E3E7);
  static const Color errorText = Color(0xFFC62F35);
  static const Color errorContainer = Color(0xFFFDECEC);
  static const Color snackbarAction = Color(0xFFFFB547);

  // Dark.
  static const Color darkPrimary = Color(0xFF22D3EE);
  static const Color darkPrimaryContainer = Color(0xFF0E3A47);
  static const Color darkPillText = Color(0xFFA5F3FC);
  static const Color darkScaffold = Color(0xFF0B1A21);
  static const Color darkSurface = Color(0xFF12262F);
  static const Color darkReadSurface = Color(0xFF0F2128);
  static const Color darkOnSurface = Color(0xFFE6EEF1);
  static const Color darkReadTitle = Color(0xFF9FB1B9);
  static const Color darkSubtitle = Color(0xFF8AA0A9);
  static const Color darkOutline = Color(0xFF5E7A86);
  static const Color darkOutlineVariant = Color(0xFF2B4450);
  static const Color darkError = Color(0xFFFF8A8E);
  static const Color darkErrorContainer = Color(0xFF3A1D20);
  static const Color darkSnackbarAction = Color(0xFF8A4B00);
}
