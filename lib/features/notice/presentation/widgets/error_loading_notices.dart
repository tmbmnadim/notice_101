import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/l10n/locale_keys.g.dart';
import 'package:notice_101/core/theme/theme_context_x.dart';

/// Centered "couldn't load" message with a Retry button. Meant to fill the
/// remaining space of a scroll view (`SliverFillRemaining`).
class ErrorLoadingNotices extends StatelessWidget {
  final VoidCallback onRetry;
  const ErrorLoadingNotices({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            backgroundColor: context.colors.onSurface,
            radius: 56,
            child: Icon(
              Icons.notification_important_sharp,
              size: 56,
              color: context.colors.surface,
            ),
          ),
          SizedBox(height: context.spacing.md),
          Text(
            LocaleKeys.notices_error_title.tr(),
            style: context.textStyles.titleMedium,
            textAlign: TextAlign.center,
          ),
          Text(
            LocaleKeys.notices_error_message.tr(),
            style: context.textStyles.bodyLarge,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: context.spacing.md),
          ElevatedButton(
            onPressed: onRetry,
            style: ElevatedButton.styleFrom(
              backgroundColor: context.colors.primary,
              foregroundColor: context.colors.onPrimary,
            ),
            child: Text(
              LocaleKeys.common_retry.tr(),
              style: context.textStyles.labelLarge?.copyWith(
                color: context.colors.onPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
