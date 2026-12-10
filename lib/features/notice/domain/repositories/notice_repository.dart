import 'package:notice_101/features/notice/domain/entities/notice.dart';
import 'package:notice_101/features/notice/domain/entities/notice_filter.dart';

/// All methods throw a `NoticeException` when they fail.
abstract interface class NoticeRepository {
  /// Notices with `isRead` already merged with what is saved on the device.
  Future<List<Notice>> getNotices({NoticeFilter filter = NoticeFilter.all});

  /// Marks one notice read on the server, then saves it on the device.
  Future<void> markAsRead(String noticeId);

  /// Marks every notice read on the server, then saves every notice this
  /// repository has seen on the device. Returns how many the server updated.
  Future<int> markAllAsRead();
}
