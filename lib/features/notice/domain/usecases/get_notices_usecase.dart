import 'package:notice_101/features/notice/domain/entities/notice.dart';
import 'package:notice_101/features/notice/domain/entities/notice_filter.dart';
import 'package:notice_101/features/notice/domain/repositories/notice_repository.dart';

class GetNoticesUseCase {
  const GetNoticesUseCase(this._repository);

  final NoticeRepository _repository;

  Future<List<Notice>> call({NoticeFilter filter = NoticeFilter.all}) =>
      _repository.getNotices(filter: filter);
}
