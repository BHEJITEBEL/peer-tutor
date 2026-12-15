import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tutor_board/main.dart';
import 'package:tutor_board/models/tutor.dart';

void main() {
  test('Tutor survives toJson -> fromJson', () {
    const tutor = Tutor(
      id: '1',
      name: 'Aisyah',
      subjectCode: 'CSCI 4311',
      subjectName: 'Mobile App Dev',
      ratePerHour: 15,
      contact: '012-3456789',
      availableDays: 'Mon',
      isFavorite: true,
    );
    final copy = Tutor.fromJson(tutor.toJson());
    expect(copy.name, 'Aisyah');
    expect(copy.ratePerHour, 15.0);
    expect(copy.isFavorite, true);
  });

  testWidgets('App opens on the tutor list with sample data', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const TutorBoardApp());
    await tester.pumpAndSettle();
    expect(find.text('Peer Tutors'), findsOneWidget);
    expect(find.text('Aisyah Rahman'), findsOneWidget);
  });

  testWidgets('Add form validates, then saves a new tutor', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const TutorBoardApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Add tutor'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Name is required'), findsOneWidget);
    expect(find.text('Rate must be a number'), findsOneWidget);

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Siti');
    await tester.enterText(fields.at(1), 'info2101');
    await tester.enterText(fields.at(3), '0');
    await tester.enterText(fields.at(4), 'siti@example.com');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Rate must be greater than 0'), findsOneWidget);

    await tester.enterText(fields.at(3), '8');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Siti'), findsOneWidget);
    expect(find.text('INFO 2101'), findsOneWidget); // new filter chip

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('tutors'), contains('Siti'));
  });

  testWidgets('Search and subject filter narrow the list', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const TutorBoardApp());
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(ChoiceChip, 'MATH 1310'));
    await tester.pumpAndSettle();
    expect(find.text('Daniel Lim'), findsOneWidget);
    expect(find.text('Aisyah Rahman'), findsNothing);

    await tester.tap(find.widgetWithText(ChoiceChip, 'All'));
    await tester.enterText(find.byType(TextField).first, 'nurul');
    await tester.pumpAndSettle();
    expect(find.text('Nurul Huda'), findsOneWidget);
    expect(find.text('Daniel Lim'), findsNothing);
  });

  testWidgets('Delete asks for confirmation, star shows in Favourites', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const TutorBoardApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Daniel Lim'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(find.text('Delete tutor?'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Delete').last);
    await tester.pumpAndSettle();
    expect(find.text('Daniel Lim'), findsNothing);

    await tester.tap(find.byTooltip('Add favourite').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Favourites'));
    await tester.pumpAndSettle();
    expect(find.text('Favourite Tutors'), findsOneWidget);
    expect(find.text('Aisyah Rahman'), findsOneWidget);
    expect(find.text('Nurul Huda'), findsNothing); // not starred
  });
}
