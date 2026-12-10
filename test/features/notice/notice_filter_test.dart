import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notice/domain/entities/notice.dart';
import 'package:notice_101/features/notice/domain/entities/notice_category.dart';
import 'package:notice_101/features/notice/presentation/state_manager/notice_filter_notifier.dart';
import 'package:notice_101/features/notice/presentation/state_manager/notice_filter_state.dart';

Notice _notice(
  String id, {
  required NoticeCategory category,
  required bool isRead,
}) => Notice(
  id: id,
  category: category,
  titleEn: id,
  titleBn: id,
  bodyEn: id,
  bodyBn: id,
  publishedAt: DateTime.utc(2026, 12, 10),
  isRead: isRead,
);

void main() {
  final notices = [
    _notice('a', category: NoticeCategory.exams, isRead: false),
    _notice('b', category: NoticeCategory.classes, isRead: true),
    _notice('c', category: NoticeCategory.general, isRead: false),
  ];

  List<String> ids(NoticeFilterState state) =>
      state.apply(notices).map((n) => n.id).toList();

  test('each filter picks the right notices', () {
    expect(ids(const NoticeFilterState()), ['a', 'b', 'c']);
    expect(ids(const NoticeFilterState(filter: NoticeListFilter.unread)), [
      'a',
      'c',
    ]);
    expect(ids(const NoticeFilterState(filter: NoticeListFilter.exams)), ['a']);
    expect(ids(const NoticeFilterState(filter: NoticeListFilter.classes)), [
      'b',
    ]);
  });

  test('an opened notice stays in the Unread list after it is read', () {
    final afterReading = [
      notices[0].copyWith(isRead: true),
      notices[1],
      notices[2],
    ];
    const unread = NoticeFilterState(filter: NoticeListFilter.unread);
    const unreadWithOpened = NoticeFilterState(
      filter: NoticeListFilter.unread,
      openedIds: {'a'},
    );

    expect(unread.apply(afterReading).map((n) => n.id), ['c']);
    expect(unreadWithOpened.apply(afterReading).map((n) => n.id), ['a', 'c']);
  });

  test('switching filter forgets opened notices', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final notifier = container.read(noticeFilterProvider.notifier);

    notifier.select(NoticeListFilter.unread);
    notifier.markOpened('a');
    expect(container.read(noticeFilterProvider).openedIds, {'a'});

    notifier.select(NoticeListFilter.exams);
    expect(container.read(noticeFilterProvider).openedIds, isEmpty);
    expect(container.read(noticeFilterProvider).filter, NoticeListFilter.exams);
  });
}
