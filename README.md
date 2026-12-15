# TutorBoard: Peer Tutor Board

CSCI 4311 Mobile Application Development · Group project · Topic #17 **Peer Tutor Board**

A board where students who offer to tutor are listed with their subject code, rate and
availability. Our twist: **filter the list by subject code**.

## How to run

```bash
flutter pub get
flutter run
```

Run on an Android emulator, iOS simulator or a phone (`flutter devices` lists them).

To prove data survives a restart: add or edit a tutor, fully stop the app (`q` in the
terminal, not hot reload), then `flutter run` again. Your changes are still there.

Run the tests: `flutter test`

## Features checklist

### Core spec (all 7)

- [x] **1. Four screens + navigation**: Tutors list, Tutor detail, Add/Edit form, About, in a bottom-nav shell (`NavigationBar` + `IndexedStack`) with `Navigator.push` to detail and form
- [x] **2. Model class with 5+ fields**: `Tutor` has 8 fields; a `List<Tutor>` is held in state in `ShellScreen`
- [x] **3. Full CRUD**: add (form), read (list + detail), update (edit form), delete (with confirm dialog)
- [x] **4. Data survives a restart**: `TutorStorage` saves the list to `shared_preferences` as JSON after every change
- [x] **5. Search / filter**: search field filters as you type + subject-code `ChoiceChip` filter (topic twist)
- [x] **6. Form validation (4 rules)**: name required, subject code must be 4 letters + 4 digits, rate must be a number > 0, contact required
- [x] **7. Custom widget reused**: `TutorCard` is used on the Tutors tab and the Favourites tab

### Extension (2 members = 1 required)

- [x] **E1 Favourite / pin items + "favourites only" view**: star on each card and on the detail screen; Favourites tab shows starred tutors only

## Where to find things (viva guide)

| "Show me where..." | File |
|---|---|
| the model class | `lib/models/tutor.dart` |
| toJson / fromJson | `lib/models/tutor.dart` |
| the item is saved / loaded | `lib/services/tutor_storage.dart`, called from `_loadTutors` and `_save` in `lib/screens/shell_screen.dart` |
| the list is held in state | `_tutors` in `lib/screens/shell_screen.dart` |
| add / update / delete happen | `_addTutor`, `_updateTutor`, `_deleteTutor` in `lib/screens/shell_screen.dart` |
| the list is filtered | `_visibleTutors` in `lib/screens/tutors_screen.dart` |
| validation happens | `_required`, `_validateCode`, `_validateRate` in `lib/screens/tutor_form_screen.dart` |
| the delete confirm dialog | `_confirmDelete` in `lib/screens/tutor_detail_screen.dart` |
| the custom widget | `lib/widgets/tutor_card.dart` |
| navigation | `lib/screens/shell_screen.dart` (tabs, `_openDetail`, `_openAddForm`) |
| sample data on first run | `lib/data/sample_tutors.dart` |

## Project structure

```
lib/
  main.dart                    app entry, theme
  models/tutor.dart            Tutor model (8 fields, copyWith, toJson/fromJson)
  data/sample_tutors.dart      starting data for the first run
  services/tutor_storage.dart  shared_preferences save/load
  widgets/tutor_card.dart      reusable TutorCard
  screens/
    shell_screen.dart          bottom tabs, owns the tutor list + CRUD
    tutors_screen.dart         list + search + subject-code filter
    favorites_screen.dart      E1: starred tutors only
    tutor_detail_screen.dart   details, edit, delete
    tutor_form_screen.dart     add/edit form with validation
    about_screen.dart          app info + team
```

## Contribution table

| Member | Matric no. | Built |
|---|---|---|
| Imran Hakim bin Zaini | 2311057 | `Tutor` model + toJson/fromJson, `TutorStorage`, Tutors list screen, search, subject-code filter, `TutorCard`, bottom-nav shell |
| Ashraf Mohammed Aman | 2325825 | Tutor detail screen, Add/Edit form + validation, delete confirm dialog, About screen, E1 favourites |
