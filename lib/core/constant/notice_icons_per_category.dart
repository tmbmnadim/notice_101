import 'package:material_ui/material_ui.dart';

class NoticeIcons {
  NoticeIcons._();
  static const Map<String, IconData> _iconsByCategory = {
    'classes': Icons.class_outlined,
    'general': Icons.info_outline,
    'exams': Icons.assignment_outlined,
  };

  static IconData forCategory(String category) {
    return _iconsByCategory[category.toLowerCase().trim()] ??
        Icons.notifications;
  }
}
