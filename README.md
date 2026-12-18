# Flutter Profile Assignment

An individual university in-class project built with Flutter and Dart. The application demonstrates mobile interface development, reusable widget construction, interactive state management, and introductory widget testing.

## Project Overview

The application presents a single-screen profile containing a name, email address, avatar placeholder, and points counter. A floating action button allows the user to increment the points value, which updates immediately through Flutter's state management mechanism.

The project was developed individually as part of academic work to strengthen practical mobile application development skills.

## Features

- Single-screen profile interface
- Name, email, and points display
- Circular avatar placeholder with a decorative checkmark
- Interactive points counter initialized to zero
- Floating action button for incrementing points
- State updates using `StatefulWidget` and `setState()`
- Reusable helper methods for the avatar and profile sections
- Material Design 3 theme, built-in icons, and custom styling
- Basic counter interaction widget test

## Technology Stack

| Technology | Purpose |
| --- | --- |
| Flutter | Application framework and user interface |
| Dart | Application logic and state management |
| Material Design 3 | Theme and interface components |
| Flutter Test | Widget interaction testing |
| Flutter Lints | Static analysis configuration |

The project declares a Dart SDK constraint of `^3.13.1` in `pubspec.yaml`. Use a Flutter SDK containing a compatible Dart version.

## Application Logic

1. The application starts with the points counter set to zero.
2. The profile page displays the configured profile information and current points.
3. The user taps the floating action button.
4. The `addPoint()` method increments the points value inside a `setState()` call.
5. Flutter rebuilds the relevant interface to display the updated points value.

Points are stored in component state and are not persisted between application sessions.

## UI Organization

| Component | Responsibility |
| --- | --- |
| `MyApp` | Configures the Material application theme and home page |
| `ProfilePage` | Defines the stateful profile screen |
| `_ProfilePageState` | Manages the points value and builds the interface |
| `_buildAvatar()` | Constructs the avatar placeholder and decorative checkmark |
| `_buildSection()` | Reuses the layout for labeled profile information |
| `addPoint()` | Increments the counter and triggers an interface update |

## Project Structure

```text
flutter-profile-assignment/
├── lib/
│   └── main.dart
├── test/
│   └── widget_test.dart
├── analysis_options.yaml
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

Flutter platform directories for Android, iOS, Linux, macOS, web, and Windows are also included. Successful builds on these targets have not been verified.

## Getting Started

### Prerequisites

- Git
- Flutter SDK with a Dart version compatible with the project's SDK constraint
- A configured Flutter development target, such as an Android emulator, physical device, or Chrome browser

### Installation

Clone the repository:

```bash
git clone https://github.com/chaniru-weerasuriya/flutter-profile-assignment.git
cd flutter-profile-assignment
```

Check the development environment and available devices:

```bash
flutter --version
flutter doctor
flutter devices
```

Install dependencies:

```bash
flutter pub get
```

Run the application on a configured development target:

```bash
flutter run
```

To attempt a web run with Chrome configured:

```bash
flutter run -d chrome
```

These are intended development instructions. Successful runtime execution is not currently confirmed.

## Testing and Code Quality

Run the existing widget test:

```bash
flutter test
```

Run static analysis:

```bash
flutter analyze
```

The included widget test checks that the counter initially displays zero, simulates a tap on the add icon, and expects the displayed value to change to one.

The test source is present, but no current passing test result or static analysis result has been recorded.

## Implementation Status

| Area | Status |
| --- | --- |
| Profile interface and theme | Implemented in source code |
| Reusable interface helper methods | Implemented in source code |
| Points increment behavior | Implemented in source code |
| Counter interaction widget test | Included; result not recorded |
| Application execution | Not currently confirmed |
| Static analysis and platform builds | Not verified |

## Learning Outcomes

- Developing Flutter interfaces using Material widgets
- Differentiating stateless and stateful widgets
- Managing state and responding to button interactions with `setState()`
- Creating reusable widget helper methods
- Organizing layouts using rows, columns, stacks, and positioning
- Applying typography, spacing, icons, and custom styling
- Understanding basic widget interaction testing
- Managing Flutter dependencies and analysis configuration

## Limitations and Future Improvements

The current application is a single-screen academic demonstration. Profile information is hardcoded, the checkmark is decorative rather than an actual identity verification indicator, and points are stored only in memory. Authentication, profile editing, backend integration, and persistent storage are not implemented.

Possible enhancements include:

- Replace hardcoded personal profile data with fictional sample data
- Add editable profile fields with input validation
- Persist the points counter between application sessions
- Improve accessibility and responsive layout behavior
- Expand widget tests to cover profile labels and repeated interaction
- Add automated static analysis and test checks through GitHub Actions

*Individual university in-class project developed for practical learning in Flutter and Dart.*
