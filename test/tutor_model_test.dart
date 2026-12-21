import 'package:flutter_test/flutter_test.dart';
import 'package:tutor_board/models/tutor.dart';
import 'package:tutor_board/models/tutoring_session.dart';

void main() {
  group('Tutor model', () {
    test('serializes and restores all primary tutor fields', () {
      const tutor = Tutor(
        id: 'test-1',
        name: 'mo AMan',
        subjectCode: 'CSCI 4311',
        subjectName: 'Mobile Application Development',
        ratePerHour: 15,
        contact: 'moaman@example.com',
        availableDays: 'Monday afternoon',
        isFavorite: true,
        faculty: 'KICT',
        campus: 'Gombak',
        bio: 'Flutter and Dart support.',
        teachingMode: 'Both',
        isOwnListing: true,
      );

      final restored = Tutor.fromJson(tutor.toJson());
      expect(restored.id, tutor.id);
      expect(restored.name, tutor.name);
      expect(restored.subjectCode, tutor.subjectCode);
      expect(restored.ratePerHour, tutor.ratePerHour);
      expect(restored.isFavorite, isTrue);
      expect(restored.isOwnListing, isTrue);
    });

    test('reads tutor records saved by the earlier app version', () {
      final restored = Tutor.fromJson({
        'id': 'old-1',
        'name': 'Aisyah Rahman',
        'subjectCode': 'CSCI 4311',
        'subjectName': 'Mobile Application Development',
        'ratePerHour': 15,
        'contact': '0123456789',
        'availableDays': 'Monday',
        'isFavorite': false,
      });
      expect(restored.name, 'Aisyah Rahman');
      expect(restored.faculty, 'KICT');
      expect(restored.campus, 'Gombak');
    });
  });

  test('session serializes date, booking status and estimated cost', () {
    final session = TutoringSession(
      id: 's1',
      tutorId: 't1',
      tutorName: 'Aiman Faris',
      studentName: 'mo AMan',
      subjectCode: 'CSCI 4311',
      topic: 'Flutter forms',
      dateTime: DateTime(2026, 12, 22, 14),
      durationMinutes: 60,
      teachingMode: 'Online',
      location: 'Google Meet',
      status: 'pending',
      estimatedCost: 15,
    );
    final restored = TutoringSession.fromJson(session.toJson());
    expect(restored.status, 'pending');
    expect(restored.estimatedCost, 15);
    expect(restored.dateTime, session.dateTime);
  });
}
