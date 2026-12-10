import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notice/data/models/notice_model.dart';
import 'package:notice_101/features/notice/domain/entities/notice_category.dart';

/// The notices in the app's mock API asset.
List<Map<String, dynamic>> _assetNotices() {
  final decoded =
      jsonDecode(File('assets/notices.json').readAsStringSync())
          as Map<String, dynamic>;
  return (decoded['notices'] as List).cast<Map<String, dynamic>>();
}

void main() {
  test('parses snake_case JSON with a UTC ISO published_at', () {
    final model = NoticeModel.fromJson({
      'id': 'n_001',
      'category': 'classes',
      'title_en': 'Class rescheduled',
      'title_bn': 'ক্লাসের সময় পরিবর্তন',
      'body_en': 'Body',
      'body_bn': 'বিবরণ',
      'published_at': '2026-12-10T09:45:00Z',
      'is_read': false,
    });

    expect(model.category, NoticeCategory.classes);
    expect(model.publishedAt, DateTime.utc(2026, 12, 10, 9, 45));
    expect(model.isRead, isFalse);
    expect(model.toJson()['title_en'], 'Class rescheduled');
    expect(model.toJson()['published_at'], '2026-12-10T09:45:00.000Z');
  });

  test('unknown category falls back to general', () {
    final model = NoticeModel.fromJson({
      ..._assetNotices().first,
      'category': 'something_new',
    });
    expect(model.category, NoticeCategory.general);
  });

  test('entity round trip and language helpers', () {
    final notices = _assetNotices().map(NoticeModel.fromJson).toList();
    expect(notices, hasLength(5));

    final entity = notices.first.toEntity();
    expect(entity.publishedAt.isUtc, isTrue);
    expect(entity.titleFor('bn'), 'ক্লাসের সময় পরিবর্তন');
    expect(entity.titleFor('en'), 'Class rescheduled');
    expect(NoticeModel.fromEntity(entity), notices.first);
  });
}
