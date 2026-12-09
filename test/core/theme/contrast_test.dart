import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_color_schemes.dart';
import 'package:notice_101/core/theme/notice_colors.dart';

double _luminance(Color c) {
  double channel(double v) =>
      v <= 0.03928 ? v / 12.92 : math.pow((v + 0.055) / 1.055, 2.4).toDouble();
  return 0.2126 * channel(c.r) + 0.7152 * channel(c.g) + 0.0722 * channel(c.b);
}

double contrast(Color a, Color b) {
  final la = _luminance(a);
  final lb = _luminance(b);
  return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
}

void main() {
  const textMin = 4.5;
  const nonTextMin = 3.0;

  void check(
    String name,
    ColorScheme s,
    NoticeColors n, {
    required Color unreadCard,
  }) {
    group(name, () {
      test('unread title and subtitle meet 4.5:1', () {
        expect(
          contrast(s.onSurface, unreadCard),
          greaterThanOrEqualTo(textMin),
        );
        expect(
          contrast(s.onSurfaceVariant, unreadCard),
          greaterThanOrEqualTo(textMin),
        );
      });

      test('read (faded) text still meets 4.5:1', () {
        expect(
          contrast(n.readTitle, n.readSurface),
          greaterThanOrEqualTo(textMin),
        );
        expect(
          contrast(s.onSurfaceVariant, n.readSurface),
          greaterThanOrEqualTo(textMin),
        );
      });

      test('selected chip, "New" pill and error text meet 4.5:1', () {
        expect(contrast(s.onPrimary, s.primary), greaterThanOrEqualTo(textMin));
        expect(
          contrast(n.pillText, n.pillBackground),
          greaterThanOrEqualTo(textMin),
        );
        expect(
          contrast(n.errorText, s.errorContainer),
          greaterThanOrEqualTo(textMin),
        );
      });

      test('accent mark and chip outline meet 3:1', () {
        expect(
          contrast(n.accent, unreadCard),
          greaterThanOrEqualTo(nonTextMin),
        );
        expect(
          contrast(s.outline, s.surface),
          greaterThanOrEqualTo(nonTextMin),
        );
      });

      test('snackbar text and action meet 4.5:1', () {
        expect(
          contrast(s.onInverseSurface, s.inverseSurface),
          greaterThanOrEqualTo(textMin),
        );
        expect(
          contrast(n.snackbarAction, s.inverseSurface),
          greaterThanOrEqualTo(textMin),
        );
      });
    });
  }

  check(
    'light',
    AppColorSchemes.light,
    NoticeColors.light,
    unreadCard: NoticeColors.light.unreadSurface,
  );
  check(
    'dark',
    AppColorSchemes.dark,
    NoticeColors.dark,
    unreadCard: NoticeColors.dark.unreadSurface,
  );
}
