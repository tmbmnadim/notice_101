import 'package:notice_101/core/di/di.dart';
import 'package:notice_101/features/notice/domain/entities/notice.dart';
import 'package:notice_101/features/notice/domain/entities/notice_filter.dart';
import 'package:notice_101/features/notice/domain/failures/notice_exception.dart';
import 'package:notice_101/features/notice/presentation/state_manager/notices_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notices_notifier.g.dart';

@Riverpod(keepAlive: true)
class NoticesNotifier extends _$NoticesNotifier {
  /// Notices whose save is in flight. A second tap on the same notice is
  /// ignored until the first one finishes.
  final Set<String> _pendingIds = {};
  bool _markingAll = false;
  bool _failNextLoad = false;
  bool _failNextSave = false;

  /// Starts loading as soon as the provider is first read, which is when the
  /// screen opens at app start. The microtask lets [build] return before
  /// [loadNotices] sets the state.
  @override
  NoticesState build() {
    Future.microtask(loadNotices);
    return const NoticesLoading();
  }

  void setFailNextLoad(bool value) {
    _failNextLoad = value;
  }

  void setFailNextSave(bool value) {
    _failNextSave = value;
  }

  /// Loads the list and shows the loading state while it waits. Call this when
  /// the screen opens and for the error state's Retry.
  Future<void> loadNotices({NoticeFilter filter = NoticeFilter.all}) async {
    state = const NoticesLoading();
    try {
      if (_failNextLoad) {
        _failNextLoad = false;
        throw NoticeException(NoticeFailure.network);
      }
      state = NoticesLoaded(
        await ref.read(getNoticesUseCaseProvider)(filter: filter),
      );
    } on NoticeException catch (error) {
      state = NoticesError(error.failure);
    }
  }

  /// Pull to refresh. The list on screen stays put while it loads and stays
  /// put if loading fails. Returns false on failure so the screen can show
  /// a snackbar with Retry. When there is no list yet, this is a normal
  /// [loadNotices].
  Future<bool> refresh({NoticeFilter filter = NoticeFilter.all}) async {
    try {
      if (_failNextLoad) {
        _failNextLoad = false;
        throw NoticeException(NoticeFailure.network);
      }
      if (state is! NoticesLoaded) {
        await loadNotices(filter: filter);
        return state is NoticesLoaded;
      }
      state = NoticesLoaded(
        await ref.read(getNoticesUseCaseProvider)(filter: filter),
      );
      return true;
    } on NoticeException {
      return false;
    }
  }

  /// Marks the notice read on screen straight away, then saves it. If saving
  /// fails the notice goes back to unread and this returns false, so the
  /// screen can show a snackbar whose Retry calls this again.
  Future<bool> markAsRead(String noticeId) async {
    final current = state;
    if (current is! NoticesLoaded) return false;
    if (_markingAll || _pendingIds.contains(noticeId)) return true;

    final notice = current.notices
        .where((notice) => notice.id == noticeId)
        .firstOrNull;
    if (notice == null) return false;
    if (notice.isRead) return true;

    _pendingIds.add(noticeId);
    _setRead({noticeId}, true);
    try {
      if (_failNextSave) {
        _failNextSave = false;
        throw NoticeException(NoticeFailure.network);
      }
      await ref.read(markNoticeAsReadUseCaseProvider)(noticeId);
      return true;
    } on NoticeException {
      _setRead({noticeId}, false);
      return false;
    } finally {
      _pendingIds.remove(noticeId);
    }
  }

  /// Same as [markAsRead] for every unread notice. On failure only the
  /// notices this call changed go back to unread.
  Future<bool> markAllAsRead() async {
    final current = state;
    if (current is! NoticesLoaded) return false;
    if (_markingAll) return true;

    final unreadIds = {
      for (final notice in current.notices)
        if (!notice.isRead) notice.id,
    };
    if (unreadIds.isEmpty) return true;

    _markingAll = true;
    _setRead(unreadIds, true);
    try {
      if (_failNextSave) {
        _failNextSave = false;
        throw NoticeException(NoticeFailure.network);
      }
      await ref.read(markAllNoticesAsReadUseCaseProvider)();
      return true;
    } on NoticeException {
      _setRead(unreadIds, false);
      return false;
    } finally {
      _markingAll = false;
    }
  }

  /// Whether [noticeId] is being saved right now, for the card's spinner.
  bool isPending(String noticeId) => _pendingIds.contains(noticeId);

  /// Changes `isRead` for [ids] in the list as it is now, so a rollback never
  /// undoes anything else that changed in the meantime.
  void _setRead(Set<String> ids, bool isRead) {
    final current = state;
    if (current is! NoticesLoaded) return;
    state = NoticesLoaded([
      for (final Notice notice in current.notices)
        ids.contains(notice.id) ? notice.copyWith(isRead: isRead) : notice,
    ]);
  }
}
