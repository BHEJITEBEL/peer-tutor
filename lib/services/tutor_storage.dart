import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:tutor_board/models/tutor.dart';

/// Saves and loads the tutor list with shared_preferences.
/// Saving: objects -> JSON text -> "sticky note". Loading: the other way.
class TutorStorage {
  static const _key = 'tutors';

  /// Returns null the very first time the app runs (nothing saved yet).
  Future<List<Tutor>?> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key); // the sticky note, or null
    if (raw == null) return null;
    return (jsonDecode(raw) as List)
        .map((j) => Tutor.fromJson(j as Map<String, dynamic>))
        .toList();
  }

  Future<void> save(List<Tutor> tutors) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _key,
      jsonEncode(tutors.map((t) => t.toJson()).toList()),
    );
  }
}
