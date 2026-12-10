import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/l10n/locale_keys.g.dart';
import 'package:notice_101/core/theme/theme_context_x.dart';

class ErrorLoadingNotices extends StatelessWidget {
  final EdgeInsets viewPadding;
  const ErrorLoadingNotices({super.key, required this.viewPadding});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height:
          MediaQuery.of(context).size.height -
          kToolbarHeight -
          viewPadding.top -
          viewPadding.bottom -
          context.spacing.lg * 2,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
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
          SizedBox(
            height: context.spacing.md,
            width: MediaQuery.of(context).size.width,
          ),
          Text(
            LocaleKeys.notices_error_title.tr(),
            style: context.textStyles.titleMedium,
          ),
          Text(
            LocaleKeys.notices_error_message.tr(),
            style: context.textStyles.bodyLarge,
          ),
          ElevatedButton(
            onPressed: () {},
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
