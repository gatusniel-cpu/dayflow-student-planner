# Dayflow — Student Daily Planner

A minimalist Flutter planner prototype for Android and iOS, scoped for the PRO 3 / PRO 3L Mobile Application Development Weeks 01–02 milestone.

## Core workflow

Create a task → assign a date and time → view it in Today or Calendar → mark it complete.

## Features in this prototype

- Daily task list with completion status and progress
- Add and delete tasks with a title, date, and time
- Date-based schedule view
- Habit checklist
- Editable personal notes and goal
- Material 3 responsive interface

## Technology

- Flutter / Dart
- Material 3
- In-memory sample data; no external packages required

## Run locally

Install Flutter and the platform toolchain first. Verify the setup with `flutter doctor`.

```bash
git clone https://github.com/gatusniel-cpu/dayflow-student-planner.git
cd dayflow-student-planner
flutter pub get
flutter run
```

For iOS builds, use macOS with Xcode installed. Android can be run from Android Studio's emulator or a connected device.

## Project structure

```text
lib/main.dart
docs/PROJECT_PROPOSAL.md
docs/TEST_PLAN.md
pubspec.yaml
```

## Scope note

This is an educational prototype. Tasks, habits, notes, and goals are stored in memory and reset when the app process is restarted. Real push notifications, persistent local storage, accounts, cloud sync, and external calendar integration are not implemented in this milestone.

## Evidence to complete before submission

- [ ] Run on an Android emulator or physical Android device
- [ ] Run on an iOS simulator/device if available
- [ ] Capture a fresh-launch screenshot
- [ ] Test task creation, completion, and deletion
- [ ] Test the empty state and narrow-screen layout
- [ ] Conduct a voluntary usability test with consent
- [ ] Record actual expected-versus-actual results
- [ ] Add the commit hash and device/emulator details to the course checklist

Do not report device testing or participant testing as complete until it has actually been performed.
