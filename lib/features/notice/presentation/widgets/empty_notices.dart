import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/l10n/locale_keys.g.dart';
import 'package:notice_101/core/theme/theme_context_x.dart';

/// Centered message for a list with nothing to show. Meant to fill the
/// remaining space of a scroll view (`SliverFillRemaining`), so pull to
/// refresh still works. Defaults to the "No notices yet" view.
class EmptyNotices extends StatelessWidget {
  final String? title;
  final String? message;
  final IconData icon;

  const EmptyNotices({
    super.key,
    this.title,
    this.message,
    this.icon = Icons.notifications,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            backgroundColor: context.colors.onSurface,
            radius: 56,
            child: Icon(icon, size: 56, color: context.colors.surface),
          ),
          SizedBox(height: context.spacing.md),
          Text(
            title ?? LocaleKeys.notices_empty_title.tr(),
            style: context.textStyles.titleMedium,
            textAlign: TextAlign.center,
          ),
          Text(
            message ?? LocaleKeys.notices_empty_message.tr(),
            style: context.textStyles.bodyLarge,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
