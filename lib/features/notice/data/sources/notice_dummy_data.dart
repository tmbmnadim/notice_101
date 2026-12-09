import 'package:notice_101/features/notice/data/models/notice_model.dart';

/// Dummy notices for building the UI, in the same JSON shape the mock API
/// will return.
///
/// `published_at` is generated relative to [now] as an ISO-8601 UTC string,
/// so cards always show believable "2 h ago" / "Yesterday" times.
abstract final class NoticeDummyData {
  static List<Map<String, dynamic>> json({DateTime? now}) {
    final base = (now ?? DateTime.now()).toUtc();
    String ago(Duration d) => base.subtract(d).toIso8601String();

    return [
      {
        'id': 'n_001',
        'category': 'classes',
        'title_en': 'Class rescheduled',
        'title_bn': 'ক্লাসের সময় পরিবর্তন',
        'body_en': "Tomorrow's Math class moves from 4 PM to 5 PM.",
        'body_bn': 'আগামীকালের গণিত ক্লাস বিকাল ৪টার বদলে ৫টায় হবে।',
        'published_at': ago(const Duration(hours: 2)),
        'is_read': false,
      },
      {
        'id': 'n_002',
        'category': 'general',
        'title_en': 'Holiday notice',
        'title_bn': 'ছুটির বিজ্ঞপ্তি',
        'body_en': 'Classes will be off on Monday for the national holiday.',
        'body_bn': 'জাতীয় ছুটির কারণে সোমবার ক্লাস বন্ধ থাকবে।',
        'published_at': ago(const Duration(days: 3)),
        'is_read': true,
      },
      {
        'id': 'n_003',
        'category': 'exams',
        'title_en': 'Exam reminder',
        'title_bn': 'পরীক্ষার অনুস্মারক',
        'body_en':
            'Model Test 2 starts tomorrow at 10 AM. Be ready 10 minutes early.',
        'body_bn':
            'মডেল টেস্ট ২ আগামীকাল সকাল ১০টায় শুরু হবে। ১০ মিনিট আগে প্রস্তুত থাকুন।',
        'published_at': ago(const Duration(hours: 5)),
        'is_read': false,
      },
      {
        'id': 'n_004',
        'category': 'general',
        'title_en': 'App update available',
        'title_bn': 'অ্যাপের নতুন সংস্করণ এসেছে',
        'body_en': 'Update the app to get the latest fixes and features.',
        'body_bn': 'সর্বশেষ ফিক্স ও ফিচার পেতে অ্যাপ আপডেট করুন।',
        'published_at': ago(const Duration(days: 5)),
        'is_read': true,
      },
      {
        'id': 'n_005',
        'category': 'classes',
        'title_en': 'Live class recording available',
        'title_bn': 'লাইভ ক্লাসের রেকর্ডিং পাওয়া যাচ্ছে',
        'body_en': "Yesterday's English class recording is now available.",
        'body_bn': 'গতকালের ইংরেজি ক্লাসের রেকর্ডিং এখন পাওয়া যাচ্ছে।',
        'published_at': ago(const Duration(hours: 28)),
        'is_read': true,
      },
    ];
  }

  static List<NoticeModel> notices({DateTime? now}) =>
      json(now: now).map(NoticeModel.fromJson).toList();
}
