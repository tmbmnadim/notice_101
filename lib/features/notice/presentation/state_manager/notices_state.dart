import 'package:equatable/equatable.dart';
import 'package:notice_101/features/notice/domain/entities/notice.dart';
import 'package:notice_101/features/notice/domain/failures/notice_exception.dart';

sealed class NoticesState extends Equatable {
  const NoticesState();

  @override
  List<Object?> get props => [];
}

final class NoticesInitial extends NoticesState {
  const NoticesInitial();
}

final class NoticesLoading extends NoticesState {
  const NoticesLoading();
}

final class MoreNoticesLoading extends NoticesState {
  final List<Notice> notices;
  const MoreNoticesLoading(this.notices);
  @override
  List<Object?> get props => [notices];
}

final class NoticesLoaded extends NoticesState {
  final List<Notice> notices;
  const NoticesLoaded(this.notices);
  @override
  List<Object?> get props => [notices];
}

final class NoticesError extends NoticesState {
  /// Why loading failed. The UI turns this into a translated message, so a
  /// raw error text never reaches the user.
  final NoticeFailure failure;
  const NoticesError(this.failure);
  @override
  List<Object?> get props => [failure];
}
