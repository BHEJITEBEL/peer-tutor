import 'package:tutor_board/models/tutor.dart';

/// Starting values, shown only the very first time the app is opened.
const List<Tutor> sampleTutors = [
  Tutor(
    id: '1',
    name: 'Aisyah Rahman',
    subjectCode: 'CSCI 4311',
    subjectName: 'Mobile Application Development',
    ratePerHour: 15,
    contact: '012-345 6789',
    availableDays: 'Mon, Wed (evening)',
  ),
  Tutor(
    id: '2',
    name: 'Daniel Lim',
    subjectCode: 'MATH 1310',
    subjectName: 'Calculus I',
    ratePerHour: 12,
    contact: 'daniel.lim@example.com',
    availableDays: 'Tue, Thu',
  ),
  Tutor(
    id: '3',
    name: 'Nurul Huda',
    subjectCode: 'CSCI 1301',
    subjectName: 'Fundamentals of Programming',
    ratePerHour: 10,
    contact: '013-222 1188',
    availableDays: 'Weekends',
  ),
  Tutor(
    id: '4',
    name: 'Hakim Zulkifli',
    subjectCode: 'PHYS 1110',
    subjectName: 'Physics I',
    ratePerHour: 14,
    contact: 'hakim.z@example.com',
    availableDays: 'Fri (morning)',
  ),
];
