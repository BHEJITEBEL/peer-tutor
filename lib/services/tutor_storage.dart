import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:tutor_board/models/app_notification.dart';
import 'package:tutor_board/models/availability_slot.dart';
import 'package:tutor_board/models/tutor.dart';
import 'package:tutor_board/models/tutoring_session.dart';

/// Local persistence for the coursework prototype. The original `tutors` key
/// is deliberately retained so existing saved tutor records are migrated.
class TutorStorage {
  static const _tutorsKey = 'tutors';
  static const _sessionsKey = 'tutorboard_sessions_v2';
  static const _availabilityKey = 'tutorboard_availability_v1';
  static const _notificationsKey = 'tutorboard_notifications_v1';

  Future<List<T>?> _loadList<T>(String key, T Function(Map<String, dynamic>) map) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(key);
    if (raw == null || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return null;
      return decoded
          .whereType<Map>()
          .map((item) => map(Map<String, dynamic>.from(item)))
          .toList();
    } catch (_) {
      return null;
    }
  }

  Future<void> _saveList<T>(String key, List<T> items, Map<String, dynamic> Function(T) toJson) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, jsonEncode(items.map(toJson).toList()));
  }

  Future<List<Tutor>?> load() => _loadList(_tutorsKey, Tutor.fromJson);
  Future<void> save(List<Tutor> tutors) =>
      _saveList(_tutorsKey, tutors, (item) => item.toJson());

  Future<List<TutoringSession>?> loadSessions() =>
      _loadList(_sessionsKey, TutoringSession.fromJson);
  Future<void> saveSessions(List<TutoringSession> sessions) =>
      _saveList(_sessionsKey, sessions, (item) => item.toJson());

  Future<List<AvailabilitySlot>?> loadAvailability() =>
      _loadList(_availabilityKey, AvailabilitySlot.fromJson);
  Future<void> saveAvailability(List<AvailabilitySlot> slots) =>
      _saveList(_availabilityKey, slots, (item) => item.toJson());

  Future<List<AppNotification>?> loadNotifications() =>
      _loadList(_notificationsKey, AppNotification.fromJson);
  Future<void> saveNotifications(List<AppNotification> notifications) =>
      _saveList(_notificationsKey, notifications, (item) => item.toJson());
}
