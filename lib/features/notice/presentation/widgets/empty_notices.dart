import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/l10n/locale_keys.g.dart';
import 'package:notice_101/core/theme/theme_context_x.dart';

class EmptyNotices extends StatelessWidget {
  final EdgeInsets viewPadding;
  const EmptyNotices({super.key, required this.viewPadding});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height:
          MediaQuery.sizeOf(context).height -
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
              Icons.notifications,
              size: 56,
              color: context.colors.surface,
            ),
          ),
          SizedBox(
            height: context.spacing.md,
            width: MediaQuery.of(context).size.width,
          ),
          Text(
            LocaleKeys.notices_empty_title.tr(),
            style: context.textStyles.titleMedium,
          ),
          Text(
            LocaleKeys.notices_empty_message.tr(),
            style: context.textStyles.bodyLarge,
          ),
        ],
      ),
    );
  }
}
