import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice_101/features/notice/domain/entities/notice.dart';
import 'package:notice_101/features/notice/domain/entities/notice_category.dart';

part 'notice_model.freezed.dart';
part 'notice_model.g.dart';

/// One notice as the (mock) API returns it.
///
/// `published_at` is an ISO-8601 UTC string such as `2026-12-10T09:45:00Z`.
@freezed
abstract class NoticeModel with _$NoticeModel {
  const NoticeModel._();

  const factory NoticeModel({
    required String id,
    @JsonKey(unknownEnumValue: NoticeCategory.general)
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required DateTime publishedAt,
    required bool isRead,
  }) = _NoticeModel;

  factory NoticeModel.fromJson(Map<String, dynamic> json) =>
      _$NoticeModelFromJson(json);

  factory NoticeModel.fromEntity(Notice notice) => NoticeModel(
    id: notice.id,
    category: notice.category,
    titleEn: notice.titleEn,
    titleBn: notice.titleBn,
    bodyEn: notice.bodyEn,
    bodyBn: notice.bodyBn,
    publishedAt: notice.publishedAt,
    isRead: notice.isRead,
  );

  Notice toEntity() => Notice(
    id: id,
    category: category,
    titleEn: titleEn,
    titleBn: titleBn,
    bodyEn: bodyEn,
    bodyBn: bodyBn,
    publishedAt: publishedAt.toUtc(),
    isRead: isRead,
  );
}
