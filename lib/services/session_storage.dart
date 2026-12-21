import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tutor_board/models/tutoring_session.dart';

class SessionStorage {
  static const _key = 'tutoring_sessions_v1';

  Future<List<TutoringSession>?> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) return null;
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .map((item) => TutoringSession.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return null;
    }
  }

  Future<void> save(List<TutoringSession> sessions) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _key,
      jsonEncode(sessions.map((session) => session.toJson()).toList()),
    );
  }
}
