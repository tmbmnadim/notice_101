import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/theme_context_x.dart';

class NoticeFilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback? onSelected;

  /// Shown as a small badge after the label when it is above zero.
  final String? badge;

  const NoticeFilterChip({
    super.key,
    required this.label,
    required this.selected,
    this.onSelected,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    final labelColor = selected
        ? context.colors.onPrimary
        : context.colors.onSurface;

    return FilterChip(
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: context.textStyles.labelLarge!.copyWith(color: labelColor),
          ),
          if (badge != null) ...[
            SizedBox(width: context.spacing.xs),
            _Badge(text: badge!, selected: selected),
          ],
        ],
      ),
      selected: selected,
      onSelected: (_) {
        if (!selected) onSelected?.call();
      },
      showCheckmark: false,
      selectedColor: context.colors.primary,
    );
  }
}

class _Badge extends StatelessWidget {
  final String text;
  final bool selected;
  const _Badge({required this.text, required this.selected});

  @override
  Widget build(BuildContext context) {
    final colors = context.noticeColors;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.spacing.sm,
        vertical: context.spacing.xxs,
      ),
      decoration: BoxDecoration(
        color: colors.pillBackground,
        borderRadius: BorderRadius.circular(context.radii.pill),
      ),
      child: Text(
        text,
        style: context.textStyles.labelMedium!.copyWith(color: colors.pillText),
      ),
    );
  }
}
