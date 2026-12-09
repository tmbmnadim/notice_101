import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice_101/features/notice/domain/entities/notice_category.dart';

part 'notice.freezed.dart';

@freezed
abstract class Notice with _$Notice {
  const Notice._();

  const factory Notice({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,

    /// Always UTC.
    required DateTime publishedAt,
    required bool isRead,
  }) = _Notice;

  /// Bangla for `bn`, English for every other language code.
  String titleFor(String languageCode) =>
      languageCode == 'bn' ? titleBn : titleEn;

  String bodyFor(String languageCode) => languageCode == 'bn' ? bodyBn : bodyEn;
}
