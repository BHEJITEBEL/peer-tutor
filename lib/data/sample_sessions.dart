import 'package:tutor_board/models/tutoring_session.dart';

List<TutoringSession> buildSampleSessions() {
  final now = DateTime.now();
  final tomorrowAtTwo = DateTime(now.year, now.month, now.day + 1, 14);
  final twoDaysAtTen = DateTime(now.year, now.month, now.day + 2, 10);
  return [
    TutoringSession(
      id: 's_1',
      tutorId: 't_1',
      tutorName: 'Hafiz Rahman',
      studentName: 'mo AMan',
      subjectCode: 'CSC 3102',
      topic: 'Design & Analysis of Algorithms',
      dateTime: tomorrowAtTwo,
      durationMinutes: 90,
      teachingMode: 'Face-to-face',
      location: 'KICT Library Corner',
      status: 'confirmed',
      estimatedCost: 27,
      notes: 'Bring the past-year Dynamic Programming tutorial sheet.',
    ),
    TutoringSession(
      id: 's_2',
      tutorId: 't_mo_aman',
      tutorName: 'mo AMan',
      studentName: 'Aiman Faris',
      subjectCode: 'CSCI 4311',
      topic: 'Flutter form validation',
      dateTime: twoDaysAtTen,
      durationMinutes: 60,
      teachingMode: 'Online',
      location: 'Google Meet',
      status: 'pending',
      estimatedCost: 15,
      notes: 'Would like help with form validation.',
    ),
  ];
}
