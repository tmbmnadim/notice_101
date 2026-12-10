import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/theme_context_x.dart';

class NoticeFilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback? onSelected;
  const NoticeFilterChip({
    super.key,
    required this.label,
    required this.selected,
    this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(label),
      labelStyle: context.textStyles.labelLarge!.copyWith(
        color: selected ? context.colors.onPrimary : context.colors.onSurface,
      ),
      selected: selected,
      onSelected: (_) {
        if (selected) {
          onSelected?.call();
        }
      },
      showCheckmark: false,
      selectedColor: context.colors.primary,
    );
  }
}
