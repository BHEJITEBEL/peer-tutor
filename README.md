# TutorBoard — CSCI 4311 Group Project

**IIUM Peer-to-Peer Tutoring Platform** · Topic #17 · Flutter mobile application prototype

TutorBoard helps IIUM students discover peers who can support them with specific courses. Students can search tutor listings, save tutors and request sessions. Students who offer peer tutoring can manage their listing, incoming requests and weekly availability.

This is an academic prototype. Session requests, notifications and availability are stored locally with `shared_preferences`. There is no live authentication, payment processing, real-time chat or university backend.

## How to run

From the project root (the folder containing `pubspec.yaml`):

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

To test persistence, add or edit a tutor, stop the app completely, then run it again. Saved tutor records, demo sessions, availability and notifications are stored locally.

## Features checklist

### CSCI 4311 core specification

- [x] **Four required screens:** tutor list, tutor details, add/edit tutor form and About screen.
- [x] **Model class with 5+ fields:** `Tutor` includes the required tutor fields plus profile and teaching details.
- [x] **Full CRUD:** create, view, edit and delete tutor records; delete from details uses a confirmation dialog.
- [x] **Persistent data:** tutor records are serialized as JSON and saved using `shared_preferences`.
- [x] **Search/filter:** search by tutor name, subject name, faculty or course code; filter by subject code.
- [x] **Form validation:** name, subject code format, subject name, positive numeric rate and contact are validated.
- [x] **Reusable custom widget:** `TutorCard` is reused on Home, Explore and Saved Tutors.

### Required extension items

- [x] **E4 — Swipe to delete + Undo SnackBar:** swipe a tutor record from Explore; use Undo to restore it.
- [x] **E7 — Empty state:** useful empty states are shown when there are no tutor results, saved tutors, sessions, requests or availability slots.

### Additional TutorBoard prototype features

- [x] Student Home with upcoming sessions and subject categories.
- [x] Student and Tutor navigation modes.
- [x] Tutor profile details and editable tutor listing.
- [x] Session request form with date, time, duration and estimated RM cost.
- [x] Session lists with pending, confirmed, completed and cancelled states.
- [x] Tutor dashboard and incoming session request actions (accept, decline, mark completed).
- [x] Weekly availability slots can be added, marked unavailable and deleted.
- [x] Notifications, mark-as-read and mark-all-as-read.
- [x] Profile, Settings & Help and About screens.
- [x] Current demo profile name: **mo AMan**.

> The additional features are local prototype workflows. They simulate a peer-tutoring process and are not connected to real accounts or remote services.

## Where to find key implementation

| Coursework / feature | File |
|---|---|
| App entry and theme | `lib/main.dart`, `lib/app/app_theme.dart` |
| Tutor model + JSON serialization | `lib/models/tutor.dart` |
| Tutor persistence | `lib/services/tutor_storage.dart` |
| Sample tutor data | `lib/data/sample_tutors.dart` |
| Sample session data | `lib/data/sample_sessions.dart` |
| List, search and subject filter | `lib/screens/tutors_screen.dart` |
| Swipe-to-delete + Undo | `lib/screens/tutors_screen.dart` (`Dismissible` + `SnackBarAction`) |
| Tutor details and delete confirmation | `lib/screens/tutor_detail_screen.dart` |
| Add/edit form + validation | `lib/screens/tutor_form_screen.dart` |
| Reusable card widget | `lib/widgets/tutor_card.dart` |
| Bottom navigation + CRUD + persistence | `lib/screens/shell_screen.dart` |
| Favourites | `lib/screens/favorites_screen.dart` |
| Empty state widget | `lib/widgets/empty_state.dart` |
| About and team | `lib/screens/about_screen.dart` |
| Booking request form | `lib/screens/request_session_screen.dart` |
| Sessions | `lib/screens/sessions_screen.dart` |
| Tutor dashboard and requests | `lib/screens/tutor_dashboard_screen.dart`, `lib/screens/requests_screen.dart` |
| Tutor availability | `lib/screens/availability_screen.dart` |
| Notifications | `lib/screens/notifications_screen.dart` |

## Contribution table

| Member | Matric no. | Contribution |
|---|---|---|
| Imran Hakim bin Zaini | 2311057 | Tutor model and JSON serialization, local tutor storage, tutor listing, search/filter, reusable tutor card and navigation shell. |
| Ashraf Mohammed Aman | 2325825 | Tutor details, add/edit form and validation, delete confirmation, About screen, favourites and expanded TutorBoard screens. |

Please adjust this table if the final work distribution differs from the actual contributions.

## Demo videos (YouTube — Unlisted)

Each member should record their own contribution. Upload each video as **Unlisted**, not Private, then replace the pending entries below with the actual links.

| Member | Demonstration | Video link |
|---|---|---|
| Imran Hakim bin Zaini | Tutor list, detail, search/filter, reusable card and persistence | https://youtu.be/1ay8gMavqlA |
| Ashraf Mohammed Aman | Add/edit form, validation, delete confirmation, swipe-to-delete + Undo and prototype extensions | (https://youtu.be/J2KccyAeOq4) |

The lecturer's guide requests approximately 15 minutes total for the group. Each video should begin with the member's name and a brief statement of the feature being demonstrated. Make sure the final video links work in an incognito browser window.

## Submission checklist

- [ ] Run `flutter pub get`, `flutter analyze` and `flutter test` successfully.
- [ ] Test the Android build on a physical phone or emulator.
- [ ] Demonstrate every core specification item and both required extension items.
- [ ] Stop and restart the app to demonstrate persistence.
- [ ] Add each member's unlisted YouTube link to this README.
- [ ] Push the complete project and README to the GitHub repository.
- [ ] Clone the repository into a fresh folder and run `flutter pub get` and `flutter run`.
- [ ] Confirm the repository is public or the lecturer has collaborator access.
- [ ] Submit only the GitHub repository URL on iTaleem and save the submission confirmation screenshot.

## Fresh-clone verification

```bash
git clone https://github.com/BHEJITEBEL/peer-tutor-board.git
cd peer-tutor-board
flutter pub get
flutter run
```
Do this only after the final changes have been committed and pushed. Do not commit `.git/`, `build/` or `.dart_tool/` contents as project files; retain the project's existing `.gitignore`.
