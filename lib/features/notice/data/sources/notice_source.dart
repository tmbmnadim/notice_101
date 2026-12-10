import 'package:notice_101/features/notice/data/models/notice_model.dart';
import 'package:dio/dio.dart';

class NoticeDummyDataSource {
  final Dio dio;
  NoticeDummyDataSource(this.dio);

  Future<List<NoticeModel>> fetchNotices(String filter) async {
    final response = await dio.get(
      "/notices",
      queryParameters: {"filter": filter},
    );

    final noticesJson = response.data['notices'] as List<dynamic>;
    return noticesJson
        .map((noticeJson) => NoticeModel.fromJson(noticeJson))
        .toList();
  }

  Future<int> markAllNoticesAsRead() async {
    final response = await dio.post("/notices/read-all");
    return response.data['updated'] as int;
  }

  /// The API answers `{ id, is_read }`, not a full notice, so this returns
  /// just the new read flag.
  Future<bool> markNoticeAsRead(String noticeId) async {
    final response = await dio.post("/notices/$noticeId/read");
    return response.data['is_read'] as bool;
  }
}
