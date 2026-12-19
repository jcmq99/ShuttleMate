# ShuttleMate — CSCI 4311 Group Project
Section 1 · Group rb · Topic 5 — Shuttle Times

ShuttleMate is a mobile application designed to help International Islamic University Malaysia (IIUM) students browse and manage campus shuttle schedules.

## Members

1. Tengku Athirah Husna binti Tengku Amirnudin (2315968) — built: Shuttle List screen, search, sorting (E2), dynamic weekday grouping, next-bus highlighting and empty-state handling (E7).
2. Nur Lisa Ashiqeen binti Mohd Fadzullah (2312744) — built: Shuttle Details screen, reusable shuttle card and statistics card.
3. Nur Ainn Alyaa binti Aris (2315928) — built: Add/Edit Shuttle screen, form validation and CRUD operations.
4. Syarifah Noraqielah binti Syed Nor Azli (2310400) — built: About screen, JSON serialization, data persistence, system integration and testing.

## How to run it

Clone the repository:

```bash
git clone https://github.com/jcmq99/ShuttleMate.git
cd ShuttleMate
```

Install dependencies and run the application:

```bash
flutter pub get
flutter run
```

## Demo videos (unlisted — total ~15 min)

| Member | Demonstrates | Link |
|---|---|---|
| Tengku Athirah Husna | Shuttle List, search, sorting (E2), statistics card (E3), empty state (E7), next-bus highlighting| https://youtu.be/D3MNoVIaNYk |
| Nur Lisa Ashiqeen | Shuttle Details, reusable shuttle card and statistics card | https://youtu.be/HnQwVe8ZICw |
| Nur Ainn Alyaa | Add/Edit form, validation, CRUD operations and delete confirmation | https://youtu.be/uYp5DD1GyYo |
| Syarifah Noraqielah | About screen, JSON serialization, data persistence, system integration and testing. | https://youtu.be/FMi6SdfmNEc |

## Features checklist

### Core spec

- [x] 1. Four screens — Shuttle List, Shuttle Details, Add/Edit Shuttle and About
- [x] 2. One model class with five fields — route, time, day, stop and busType
- [x] 3. Full CRUD — add, read, edit and delete with confirm dialog
- [x] 4. Data survives a restart (shared_preferences)
- [x] 5. Search / filter on the list by route, boarding stop or operating day
- [x] 6. Form validation — required fields, valid operating days, bus stop and bus route
- [x] 7. One custom widget reused in two places — ShuttleCard in Shuttle List and Shuttle Details

### Topic-specific feature

- [x] Highlight the next upcoming shuttle

### Extensions (required: members - 1 = 3)

- [x] E2 — Sort Menu: sort shuttle schedules by departure time or route name
- [x] E3 — Statistics Card: display total shuttle schedules and schedules operating today
- [x] E7 — Empty State: display an informative message when no schedules are available or match the search

## Contribution table

| Member | Built |
|---|---|
| Tengku Athirah Husna binti Tengku Amirnudin | Shuttle List screen (`shuttle_list_screen.dart`), search functionality, sorting (E2) and next-bus highlighting. |
| Nur Lisa Ashiqeen binti Mohd Fadzullah | Shuttle Details screen (`shuttle_detail_screen.dart`), reusable shuttle card (`shuttle_card.dart`) and statistics card (E3). |
| Nur Ainn Alyaa binti Aris | Add/Edit Shuttle screen (`add_edit_shuttle_screen.dart`), form validation and CRUD operations. |
| Syarifah Noraqielah binti Syed Nor Azli | About screen (`about_screen.dart`), JSON serialization, data persistence (`shuttle_storage.dart`), system integration and system testing (`widget_test.dart`). |

## Technologies used

- Flutter
- Dart
- Material Design 3
- SharedPreferences
- JSON serialization
- Flutter Test
- Git and GitHub

## System testing

The application underwent manual functional testing, data persistence testing, form validation testing, navigation testing, UI testing and automated testing.

- [x] Manual testing (36/36 passed)
- [x] Automated testing (8/8 passed)
- [x] Flutter analysis (No issues found)

To execute automated tests:

```bash
flutter test
```

Result: All 8 automated tests passed.
