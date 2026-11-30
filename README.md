# Task Manager App

## About the Project
Task Manager is a simple and user-friendly Flutter application that helps users organize their daily tasks and manage their to-do list.

The application was developed as part of **Task** to practice Flutter fundamentals and state management using `StatefulWidget` and `setState()`.

## Features
- Add new tasks.
- Delete tasks individually.
- Display all tasks using `ListView.builder`.
- Show the total number of tasks.
- Clear the input field after adding a task.
- Display an empty state when there are no tasks.
- Show feedback messages when adding or deleting tasks.

## Technologies Used
- Flutter
- Dart
- Material Design
- StatefulWidget
- setState()
- ListView.builder
- TextEditingController

## Project Structure

```text
lib/
├── main.dart
├── screens/
│   └── task_screen.dart
├── widgets/
│   └── task_card.dart
└── theme/
    └── app_theme.dart
```

## How to Run

1. Clone the repository.
2. Open the project in VS Code.
3. Run:

```bash
flutter pub get
```

4. Start the application:

```bash
flutter run
```

## Task Objective
The main objective of this task is to build a functional Task Manager application and practice creating reusable widgets, handling user input, displaying dynamic lists, and updating the UI using `setState()`.
