import 'package:equatable/equatable.dart';
import 'package:notice_101/features/notice/domain/entities/notice.dart';
import 'package:notice_101/features/notice/domain/entities/notice_category.dart';

/// The chips above the list. These filter the loaded list on screen.
enum NoticeListFilter { all, unread, exams, classes }

class NoticeFilterState extends Equatable {
  const NoticeFilterState({
    this.filter = NoticeListFilter.all,
    this.openedIds = const {},
  });

  final NoticeListFilter filter;

  /// Notices opened while on the Unread filter. They stay in the list after
  /// being marked read, so a card doesn't vanish while it is being read.
  final Set<String> openedIds;

  bool matches(Notice notice) => switch (filter) {
    NoticeListFilter.all => true,
    NoticeListFilter.unread => !notice.isRead || openedIds.contains(notice.id),
    NoticeListFilter.exams => notice.category == NoticeCategory.exams,
    NoticeListFilter.classes => notice.category == NoticeCategory.classes,
  };

  List<Notice> apply(List<Notice> notices) => notices.where(matches).toList();

  @override
  List<Object?> get props => [filter, openedIds];
}
