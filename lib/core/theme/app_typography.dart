import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// Builds the text theme for a locale.
///
/// English uses Noto Sans and Bangla uses Noto Sans Bengali, so conjuncts
/// render correctly. Bangla gets a taller line height. Text is never
/// uppercased, because Bangla has no case.
abstract final class AppTypography {
  static TextTheme textTheme(Locale locale) {
    final isBangla = locale.languageCode == 'bn';
    final lineHeight = isBangla ? 1.5 : 1.35;
    final bodyHeight = isBangla ? 1.6 : 1.5;

    final base = TextTheme(
      headlineSmall: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        height: lineHeight,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        height: lineHeight,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: bodyHeight,
      ),
      bodySmall: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        height: lineHeight,
      ),
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: lineHeight,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        height: lineHeight,
      ),
    );

    return isBangla
        ? GoogleFonts.notoSansBengaliTextTheme(base)
        : GoogleFonts.notoSansTextTheme(base);
  }
}
