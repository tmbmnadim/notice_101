import 'package:notice_101/features/notice/domain/repositories/notice_repository.dart';

class MarkAllNoticesAsReadUseCase {
  const MarkAllNoticesAsReadUseCase(this._repository);

  final NoticeRepository _repository;

  /// Returns how many notices the server updated.
  Future<int> call() => _repository.markAllAsRead();
}
