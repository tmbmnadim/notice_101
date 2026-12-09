import 'package:material_ui/material_ui.dart';

/// Spacing scale. Widgets read these from the theme, never as literals.
@immutable
class AppSpacing {
  const AppSpacing();

  final double xxs = 2;
  final double xs = 4;
  final double sm = 8;
  final double md = 12;
  final double lg = 16;
  final double xl = 24;
  final double xxl = 32;
}

@immutable
class AppRadii {
  const AppRadii();

  final double sm = 8;
  final double md = 12;
  final double lg = 16;
  final double pill = 999;
}

@immutable
class AppSizes {
  const AppSizes();

  /// Minimum touch target (Android 48dp, iOS 44pt).
  final double minTouch = 48;
  final double iconTile = 44;
  final double iconGlyph = 22;
  final double accentBar = 4;
  final double unreadDot = 8;
  final double stateTile = 72;
  final double stateGlyph = 32;
  final double skeletonTitleBar = 14;
  final double skeletonSubtitleBar = 10;
  final double unreadBorder = 1.5;
  final double readBorder = 1;
  final double pendingSpinner = 14;
}

@immutable
class AppMotion {
  const AppMotion();

  final Duration fast = const Duration(milliseconds: 150);
  final Duration base = const Duration(milliseconds: 220);
  final Duration slow = const Duration(milliseconds: 300);
  final Curve easeOut = Curves.easeOutCubic;
  final Curve easeIn = Curves.easeInCubic;
}

/// Spacing, radii, sizes and motion in one [ThemeExtension].
///
/// The values are constants, so [lerp] just returns this instance.
@immutable
class AppTokens extends ThemeExtension<AppTokens> {
  const AppTokens();

  final AppSpacing spacing = const AppSpacing();
  final AppRadii radii = const AppRadii();
  final AppSizes sizes = const AppSizes();
  final AppMotion motion = const AppMotion();

  @override
  AppTokens copyWith() => this;

  @override
  AppTokens lerp(ThemeExtension<AppTokens>? other, double t) => this;
}
