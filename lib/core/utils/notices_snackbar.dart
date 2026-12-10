import 'package:material_ui/material_ui.dart';

class NoticesSnackbar {
  static void showSnackbar(
    BuildContext context,
    String message, {
    VoidCallback? onRetry,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
        action: onRetry != null
            ? SnackBarAction(
                label: 'Retry',
                onPressed: onRetry,
                textColor: Theme.of(context).colorScheme.onPrimary,
              )
            : null,
      ),
    );
  }
}
