import 'package:easy_localization/easy_localization.dart';
import 'package:notice_101/core/l10n/locale_keys.g.dart';

/// "Just now", "5 min ago", "2 h ago", "Yesterday", a weekday for the last
/// week, then a short date. Digits follow the language (Bangla digits for
/// `bn`). Needs `initializeDateFormatting` to have run for weekdays and dates.
String formatRelativeTime(
  DateTime publishedAt, {
  required String languageCode,
  DateTime? now,
}) {
  final current = (now ?? DateTime.now()).toLocal();
  final published = publishedAt.toLocal();
  final elapsed = current.difference(published);
  final numbers = NumberFormat.decimalPattern(languageCode);

  if (elapsed < const Duration(minutes: 1)) {
    return LocaleKeys.notices_time_justNow.tr();
  }
  if (elapsed < const Duration(hours: 1)) {
    return LocaleKeys.notices_time_minutesAgo.plural(
      elapsed.inMinutes,
      format: numbers,
    );
  }
  if (elapsed < const Duration(hours: 24)) {
    return LocaleKeys.notices_time_hoursAgo.plural(
      elapsed.inHours,
      format: numbers,
    );
  }

  final today = DateTime(current.year, current.month, current.day);
  final publishedDay = DateTime(published.year, published.month, published.day);
  final days = today.difference(publishedDay).inDays;
  if (days <= 1) return LocaleKeys.notices_time_yesterday.tr();
  if (days < 7) return DateFormat.E(languageCode).format(published);
  return DateFormat.MMMd(languageCode).format(published);
}
