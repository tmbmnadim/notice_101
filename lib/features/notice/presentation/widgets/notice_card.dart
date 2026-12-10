import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/constant/notice_icons_per_category.dart';
import 'package:notice_101/core/l10n/locale_keys.g.dart';
import 'package:notice_101/core/theme/theme_context_x.dart';

class NoticeCard extends StatelessWidget {
  final String category;
  final String title;
  final String subtitle;
  final String status;
  final String details;
  final bool isRead;
  final bool isLoading;

  /// Called each time the card is opened (expanded).
  final VoidCallback? onOpened;

  const NoticeCard({
    super.key,
    required this.category,
    required this.title,
    required this.subtitle,
    required this.status,
    required this.details,
    required this.isRead,
    this.isLoading = false,
    this.onOpened,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      final skeletonColor = context.colors.primary.withAlpha(30);

      Widget skeleton({required double width, required double height}) {
        return Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: skeletonColor,
            borderRadius: BorderRadius.circular(context.spacing.md),
          ),
        );
      }

      return Card(
        child: Padding(
          padding: EdgeInsets.all(context.spacing.md),
          child: Row(
            children: [
              skeleton(width: 40, height: 40),
              SizedBox(width: context.spacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    skeleton(width: 150, height: 16),
                    SizedBox(height: context.spacing.sm),
                    skeleton(width: 210, height: 12),
                  ],
                ),
              ),
              SizedBox(width: context.spacing.md),
              skeleton(width: 48, height: 14),
            ],
          ),
        ),
      );
    }

    return Card(
      elevation: isRead ? 0 : null,
      child: ExpansionTile(
        onExpansionChanged: (expanded) {
          if (expanded) onOpened?.call();
        },
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(context.spacing.md),
        ),
        collapsedShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(context.spacing.md),
        ),
        leading: Icon(
          NoticeIcons.forCategory(category),
          color: context.colors.primary,
        ),
        title: Text(title, style: context.textStyles.titleMedium),
        trailing: isRead
            ? null
            : Text(
                LocaleKeys.notices_status_new.tr(),
                style: context.textStyles.labelLarge!.copyWith(
                  color: context.colors.primary,
                ),
              ),
        subtitle: Text(
          subtitle,
          overflow: TextOverflow.ellipsis,
          style: context.textStyles.labelMedium,
        ),
        children: [ListTile(title: Text(details))],
      ),
    );
  }
}
