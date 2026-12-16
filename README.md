# ShuttleMate – Campus Shuttle Times

## 1. Project Overview

ShuttleMate is a mobile application designed to help International Islamic University Malaysia (IIUM) students browse and manage campus shuttle schedules. The application provides an organized interface for accessing shuttle routes, departure times, operating days, boarding stops and vehicle types.

**Course:** CSCI 4311 – Mobile Application Development  
**Project Topic:** SHuttleMate - Campus Shuttle Times  
**University:** International Islamic University Malaysia (IIUM)

## 2. Application Features

### Core Features

- View campus shuttle schedules grouped by operating days.
- View detailed shuttle information.
- Add new shuttle schedules.
- Edit existing shuttle schedules.
- Delete shuttle schedules with confirmation.
- Search schedules by route, boarding stop or operating day.
- Highlight the next upcoming shuttle.
- Validate user input before saving schedules.
- Retain shuttle schedules after restarting the application.
- Navigate between the Shuttle List and About screens.

### Core Requirements

- [x] Four screens with navigation
- [x] Model class with at least five fields
- [x] Full CRUD operations with delete confirmation
- [x] Data persistence using SharedPreferences
- [x] Search or filter functionality
- [x] At least two form validation rules
- [x] Custom widget reused in at least two places

### Topic-Specific Feature

- [x] Highlight the next upcoming shuttle

### Selected Extensions

| Extension | Feature | Description |
|---|---|---|
| E2 | Sort Menu | Sort shuttle schedules by departure time or route name. |
| E3 | Statistics Card | Display total shuttle schedules and schedules operating today. |
| E7 | Empty State | Display an informative message when no matching schedules are available. |

## 3. Application Screens

| Screen | Description |
|---|---|
| Shuttle List | Displays shuttle schedules, search, sorting, statistics and next-shuttle highlighting. |
| Shuttle Details | Displays detailed shuttle information and provides edit and delete actions. |
| Add/Edit Shuttle | Provides a validated form for creating and updating shuttle schedules. |
| About | Displays application information and development team members. |

## 4. Technologies Used

- Flutter
- Dart
- Material Design 3
- SharedPreferences
- JSON serialization
- Flutter Test
- Git and GitHub

## 5. Installation and Running Instructions

### Prerequisites

- Flutter SDK
- Dart SDK
- Git
- VS Code or Android Studio
- Chrome, Android emulator or supported mobile device

### Installation

Clone the repository:

```bash
git clone https://github.com/jcmq99/ShuttleMate.git
```

Navigate to the project directory:

```bash
cd ShuttleMate
```

Install the required dependencies:

```bash
flutter pub get
```

Run the application:

```bash
flutter run
```

Or run the application using Chrome:

```bash
flutter run -d chrome --web-port=8080
```

## 6. Data Model and Persistence

The application uses a Shuttle model containing five attributes:

| Attribute | Description |
|---|---|
| route | Shuttle route name |
| time | Shuttle departure time |
| day | Operating day or days |
| stop | Boarding stop |
| busType | Vehicle type |

ShuttleMate uses SharedPreferences for local data persistence. Shuttle objects are converted into JSON before being stored locally and reconstructed when the application is reopened.

This ensures that newly created, updated and deleted shuttle schedules are retained across application restarts.

## 7. System Testing

The application do manual functional testing, data persistence testing, form validation testing, navigation testing, UI testing and automated testing.

- [x] Manual testing (36/36 passed)
- [x] Automated testing (8/8 passed)
- [x] Flutter analysis (No issues found)

| Testing Category | Passed | Total |
|---|---:|---:|
| CRUD and data persistence | 10 | 10 |
| Search and empty state | 5 | 5 |
| Sorting | 2 | 2 |
| Statistics | 3 | 3 |
| Next shuttle highlighting | 2 | 2 |
| Form validation | 8 | 8 |
| Navigation and UI | 6 | 6 |
| Automated testing | 8 | 8 |
| **Total** | **44** | **44** |

**Test Pass Rate:** 100%

Manual testing was conducted using Chrome, including mobile responsive layout testing. Automated storage tests used mock SharedPreferences.

To perform static code analysis:

```bash
flutter analyze
```

Result: No issues found.

To execute automated tests:

```bash
flutter test
```

Result: All 8 automated tests passed.

## 8. Development Team and Contributions

| Team Member | Contribution |
|---|---|
| Tengku Athirah Husna binti Tengku Amirnudin | To be confirmed |
| Nur Lisa Ashiqeen binti Mohd Fadzullah | To be confirmed |
| Nur Ainn Alyaa binti Aris | To be confirmed |
| Syarifah Noraqielah binti Syed Nor Azli | About screen, Shuttle model, JSON serialization, local data persistence, navigation integration, centralized UI styling, system integration, form validation improvement and automated testing. |

## 9. Acknowledgement

This application was developed as a group project for CSCI 4311 – Mobile Application Development at the International Islamic University Malaysia.
