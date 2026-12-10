import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Keeps the read flag of each notice on the device, as one JSON map of
/// notice id to `is_read` under a single key.
class NoticesLocalSource {
  NoticesLocalSource(this._prefs);

  static const String readStateKey = 'notice_read_state';

  final SharedPreferences _prefs;

  /// Notice id to `is_read`. Empty when nothing is saved or the saved value
  /// is damaged, so a bad value never stops the app from loading.
  Map<String, bool> getReadStates() {
    final raw = _prefs.getString(readStateKey);
    if (raw == null) return {};

    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return {};
      return {
        for (final entry in decoded.entries)
          if (entry.value is bool) entry.key.toString(): entry.value as bool,
      };
    } on FormatException {
      return {};
    }
  }

  /// Replaces the saved map. Returns false if the device couldn't save it.
  Future<bool> saveReadStates(Map<String, bool> states) =>
      _prefs.setString(readStateKey, jsonEncode(states));
}
