import 'package:dio/dio.dart';
import 'package:notice_101/features/notice/data/sources/notice_source.dart';
import 'package:notice_101/features/notice/data/sources/notices_local_source.dart';
import 'package:notice_101/features/notice/domain/entities/notice.dart';
import 'package:notice_101/features/notice/domain/entities/notice_filter.dart';
import 'package:notice_101/features/notice/domain/failures/notice_exception.dart';
import 'package:notice_101/features/notice/domain/repositories/notice_repository.dart';

/// Gets notices from the (mock) API and layers the read state saved on the
/// device on top of it.
///
/// The saved read state is loaded into [_readStates] once, when the
/// repository is created at app start, and every change goes to both the
/// cache and the device. Create it once and keep it alive for the whole app,
/// otherwise the cache and [_knownIds] are lost.
class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl(this._remote, this._local) {
    _readStates = Map.of(_local.getReadStates());
  }

  final NoticeDummyDataSource _remote;
  final NoticesLocalSource _local;

  late Map<String, bool> _readStates;

  /// Every notice id seen in a fetch, so [markAllAsRead] can save them all.
  final Set<String> _knownIds = {};

  @override
  Future<List<Notice>> getNotices({
    NoticeFilter filter = NoticeFilter.all,
  }) async {
    final models = await _guard(() => _remote.fetchNotices(filter.name));

    final notices = [
      for (final model in models)
        model.toEntity().copyWith(
          isRead: _readStates[model.id] ?? model.isRead,
        ),
    ];
    _knownIds.addAll(notices.map((notice) => notice.id));

    // The saved state can make a notice read that the server still lists as
    // unread, so apply the filter again after merging.
    return filter == NoticeFilter.unread
        ? notices.where((notice) => !notice.isRead).toList()
        : notices;
  }

  @override
  Future<void> markAsRead(String noticeId) async {
    await _guard(() => _remote.markNoticeAsRead(noticeId));
    await _saveReadStates({..._readStates, noticeId: true});
  }

  @override
  Future<int> markAllAsRead() async {
    final updated = await _guard(_remote.markAllNoticesAsRead);
    await _saveReadStates({
      ..._readStates,
      for (final id in _knownIds) id: true,
    });
    return updated;
  }

  /// Saves first and only then swaps the cache, so the cache never claims a
  /// notice is read when the device didn't keep it.
  Future<void> _saveReadStates(Map<String, bool> states) async {
    final saved = await _local.saveReadStates(states);
    if (!saved) throw const NoticeException(NoticeFailure.storage);
    _readStates = states;
  }

  Future<T> _guard<T>(Future<T> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      throw NoticeException(switch (error.type) {
        DioExceptionType.connectionError ||
        DioExceptionType.connectionTimeout ||
        DioExceptionType.sendTimeout ||
        DioExceptionType.receiveTimeout => NoticeFailure.network,
        DioExceptionType.badResponse => NoticeFailure.server,
        _ => NoticeFailure.unknown,
      });
    } on FormatException {
      throw const NoticeException(NoticeFailure.server);
    }
  }
}
