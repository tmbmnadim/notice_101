import 'package:notice_101/features/notice/presentation/state_manager/notice_filter_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_filter_notifier.g.dart';

@Riverpod(keepAlive: true)
class NoticeFilterNotifier extends _$NoticeFilterNotifier {
  @override
  NoticeFilterState build() => const NoticeFilterState();

  /// Switching filters forgets which notices were opened on the last one.
  void select(NoticeListFilter filter) {
    if (filter == state.filter) return;
    state = NoticeFilterState(filter: filter);
  }

  void markOpened(String noticeId) {
    if (state.openedIds.contains(noticeId)) return;
    state = NoticeFilterState(
      filter: state.filter,
      openedIds: {...state.openedIds, noticeId},
    );
  }
}
