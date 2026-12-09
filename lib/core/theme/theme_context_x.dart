import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_tokens.dart';
import 'package:notice_101/core/theme/notice_colors.dart';

/// Shortcuts for reading design tokens from the current theme.
extension ThemeContextX on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get textStyles => Theme.of(this).textTheme;

  AppTokens get _tokens => Theme.of(this).extension<AppTokens>()!;
  AppSpacing get spacing => _tokens.spacing;
  AppRadii get radii => _tokens.radii;
  AppSizes get sizes => _tokens.sizes;
  AppMotion get motion => _tokens.motion;

  NoticeColors get noticeColors => Theme.of(this).extension<NoticeColors>()!;

  /// Returns [duration], or [Duration.zero] when the user asked to reduce
  /// motion.
  Duration motionDuration(Duration duration) =>
      MediaQuery.disableAnimationsOf(this) ? Duration.zero : duration;
}
