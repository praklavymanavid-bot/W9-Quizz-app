import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class HistoryStorage {
  static const _key = 'quiz_history';

  /// Save a score entry (timestamp + score)
  static Future<void> addScore(int correct, int total) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> raw = prefs.getStringList(_key) ?? [];

    final entry = jsonEncode({
      'date': DateTime.now().toIso8601String(),
      'correct': correct,
      'total': total,
    });

    raw.insert(0, entry); // latest first
    await prefs.setStringList(_key, raw);
  }

  static Future<List<Map<String, dynamic>>> getHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> raw = prefs.getStringList(_key) ?? [];
    return raw
        .map((s) => Map<String, dynamic>.from(jsonDecode(s) as Map))
        .toList();
  }

  static Future<void> clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
