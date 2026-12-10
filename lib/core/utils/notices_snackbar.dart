import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/l10n/locale_keys.g.dart';

class NoticesSnackbar {
  /// Shows [message], replacing any snackbar already on screen. With
  /// [onRetry] it gets a Retry action and stays a little longer.
  static void showSnackbar(
    BuildContext context,
    String message, {
    VoidCallback? onRetry,
  }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: Duration(seconds: onRetry != null ? 6 : 2),
          action: onRetry != null
              ? SnackBarAction(
                  label: LocaleKeys.common_retry.tr(),
                  onPressed: onRetry,
                )
              : null,
        ),
      );
  }
}
