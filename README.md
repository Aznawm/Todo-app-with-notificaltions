# GetX Todo & Notification App

A modern, highly functional task management application built with Flutter using the **GetX** ecosystem for state management, dependency injection, and routing.

## 🚀 Key Features

- **Task Management**: Create, view, update, and delete tasks.
- **Persistence**: 
  - **Sqlite**: Uses `sqflite` for storing task data locally.
  - **Get Storage**: Uses `get_storage` for persisting app settings (like theme mode).
- **Beautiful UI**: 
  - Custom themes (Dark & Light modes).
  - Clean, responsive layouts using Google Fonts (Inter, Roboto, etc.).
  - Date picking via `date_picker_timeline`.
  - Animations using `flutter_staggered_animations`.
- **Reminders**: Integrated local notifications to alert users about upcoming tasks.

## 🛠️ Technology Stack

- **Flutter**: UI Framework.
- **GetX**: State management, routing, and dependency injection.
- **Sqflite**: Local SQL database.
- **Flutter Local Notifications**: System-level alerts.
- **Timezone**: Accurate scheduling for reminders.

## 🏗️ Project Structure

- `lib/db/`: Database helper and migration logic.
- `lib/controllers/`: GetX Controllers for UI logic and data management.
- `lib/models/`: Data structures (Task model).
- `lib/services/`: External integrations (Notification services).
- `lib/themes/`: Color palettes and typography definitions.
- `lib/screens/`: App pages (Home, Add Task).

## ⚠️ Known Limitations

### Scheduled Notifications
> [!IMPORTANT]
> **Scheduled notifications are not fully implemented.**
>
> While the app supports one-time reminders based on the selected "Remind" minutes before a task, the **"Repeat"** functionality (Daily, Weekly, Monthly) is currently a UI placeholder and does not correctly schedule recurring notifications. Only the initial reminder will trigger.

---

## 🏁 Getting Started

1. Ensure you have Flutter installed.
2. Run `flutter pub get` to install dependencies.
3. Run the project using `flutter run`.
