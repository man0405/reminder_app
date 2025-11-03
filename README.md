# Reminder App 🔔

A Flutter application for scheduling reminders with local notifications.

## Demo
https://github.com/user-attachments/assets/05044de8-4e62-40f3-a7c7-e64579f398de

## Features

- ✅ Create reminders with custom titles and descriptions
- ⏰ Schedule reminders with DateTimePicker
- 🔔 Local push notifications at scheduled times
- 📱 Cross-platform support (iOS, Android, macOS, Web, Linux, Windows)
- 🎨 Clean, modern UI with Material Design 3
- 🗑️ Delete reminders
- ⚡ Async background notification triggers

## Technical Stack

### Dependencies
- **flutter_local_notifications** (^18.0.1) - Local notification support
- **timezone** (^0.9.4) - Timezone handling for scheduled notifications
- **intl** (^0.19.0) - Date and time formatting

### Key Features Implementation

1. **Local Notifications**
   - Configured notification channels for Android
   - iOS/macOS permissions handling
   - Scheduled notifications using timezone-aware scheduling
   - Exact alarm scheduling for Android

2. **DateTimePicker**
   - Separate date and time pickers
   - Validation to prevent past date/time selection
   - Formatted display of selected date/time

3. **Async Background Triggers**
   - Notifications trigger even when app is closed
   - Boot receiver to restore scheduled notifications after device restart
   - Persistent notification scheduling

## Project Structure

```
lib/
├── main.dart                          # App entry point
├── models/
│   └── reminder.dart                  # Reminder data model
├── screens/
│   ├── home_screen.dart              # Main screen displaying reminders
│   └── add_reminder_screen.dart      # Screen to create new reminders
└── services/
    └── notification_service.dart      # Notification management service
```

## Setup & Installation

### Prerequisites
- Flutter SDK (3.9.2 or higher)
- Dart SDK (included with Flutter)
- iOS Simulator / Android Emulator / Physical Device

### Installation Steps

1. **Clone and navigate to the project:**
   ```bash
   cd reminder_app
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the app:**
   ```bash
   flutter run
   ```

## Platform-Specific Configuration

### Android
The following permissions are configured in `android/app/src/main/AndroidManifest.xml`:
- `RECEIVE_BOOT_COMPLETED` - Restore notifications after reboot
- `VIBRATE` - Vibration for notifications
- `POST_NOTIFICATIONS` - Display notifications (Android 13+)
- `SCHEDULE_EXACT_ALARM` - Schedule exact time notifications
- `USE_EXACT_ALARM` - Use exact alarm API

### iOS/macOS
Permissions are requested at runtime:
- Alert permission
- Badge permission
- Sound permission

## Usage

### Creating a Reminder

1. Tap the **"+ Add Reminder"** floating action button
2. Enter a title (required) and optional description
3. Select the date by tapping the **Date** card
4. Select the time by tapping the **Time** card
5. Tap **"Save Reminder"** to schedule

### Managing Reminders

- View all scheduled reminders on the home screen
- Reminders show:
  - Title and description
  - Scheduled date and time
  - Active/inactive status indicator
- Delete a reminder by tapping the delete icon and confirming

### Notification Behavior

- Notifications appear at the scheduled time
- Notifications work even when the app is closed
- App icon badge updates on iOS/macOS
- Sound and vibration alerts (if enabled in device settings)

## Code Highlights

### Notification Service
```dart
// Schedule a notification
await notificationService.scheduleNotification(
  id: reminder.id,
  title: reminder.title,
  body: reminder.description,
  scheduledDate: reminder.scheduledTime,
);
```

### DateTimePicker Implementation
```dart
// Date picker with custom theme
await showDatePicker(
  context: context,
  initialDate: _selectedDateTime,
  firstDate: DateTime.now(),
  lastDate: DateTime.now().add(const Duration(days: 365)),
);

// Time picker
await showTimePicker(
  context: context,
  initialTime: TimeOfDay.fromDateTime(_selectedDateTime),
);
```

## Future Enhancements

- 💾 Persistent storage (SQLite/Hive)
- 🔄 Recurring reminders (daily, weekly, monthly)
- 🏷️ Categories and tags
- 🎨 Custom notification sounds
- 📊 Reminder statistics
- 🌙 Dark mode support
- ☁️ Cloud sync

## Troubleshooting

### Notifications not appearing (Android)
- Ensure notification permissions are granted in device settings
- Check that "Do Not Disturb" mode is disabled
- Verify battery optimization is not restricting the app

### Notifications not appearing (iOS)
- Grant notification permissions when prompted
- Check notification settings in Settings > Notifications > Reminder App

## License

This project is created for educational purposes.

## Author

University Cross-Platform Development Project

---

**Note:** This app demonstrates core Flutter concepts including state management, async operations, native platform integrations, and UI/UX best practices.
