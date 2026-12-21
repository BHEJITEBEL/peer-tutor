# TutorBoard UI alignment update

The previous Dart build was a functional approximation, not a close visual
translation of the approved Gemini prototype. This revision addresses the
visible differences reported from the Android emulator.

## Updated areas

- `lib/screens/home_screen.dart`
  - Shows the complete `mo AMan` greeting.
  - Adds the prominent “Find a tutor” heading and Search button.
  - Uses the violet gradient upcoming-session card, with mode, date/time,
    location and View details action.
  - Uses white subject tiles with coloured icon treatments.
  - Renames Featured tutors to Recommended Tutors.
  - Shows the current user's tutor listing first.

- `lib/widgets/tutor_card.dart`
  - Adds the compact horizontal-style tutor card used on Home.
  - Shows subject, mode, rating, review count and hourly rate.

- `lib/screens/shell_screen.dart`
  - Replaces the standard Material NavigationBar with the expanding selected
    pill and icon-only inactive tabs from the prototype.
  - Migrates the unchanged default demo tutor/session to the approved sample
    data without overwriting custom user-created records.

- `lib/data/sample_tutors.dart` and `lib/data/sample_sessions.dart`
  - Align the first recommended tutors and upcoming session with the prototype.

- `lib/models/tutor.dart`
  - Adds demo rating and review-count fields used by the compact tutor card.

## Verification note

The ZIP structure and internal imports were reviewed. Flutter/Dart SDK was not
available in the packaging environment, so run `flutter analyze`, `flutter test`
and `flutter run` locally before submitting or merging to `main`.
