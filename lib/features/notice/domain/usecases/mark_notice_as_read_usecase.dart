import 'package:notice_101/features/notice/domain/repositories/notice_repository.dart';

class MarkNoticeAsReadUseCase {
  const MarkNoticeAsReadUseCase(this._repository);

  final NoticeRepository _repository;

  Future<void> call(String noticeId) => _repository.markAsRead(noticeId);
}
