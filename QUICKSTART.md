# Quick Start Guide - Reminder App

## How to Use

### 1. Launch the App
- Open the Reminder App on your device
- You'll see the home screen with "No reminders yet" if this is your first time

### 2. Create Your First Reminder
1. Tap the **"+ Add Reminder"** button at the bottom right
2. Fill in the reminder details:
   - **Title**: Enter what you want to be reminded about (required)
   - **Description**: Add additional details (optional)
3. Set the schedule:
   - Tap the **Date** card to select a date
   - Tap the **Time** card to select a time
4. Tap **"Save Reminder"**
5. You'll see a confirmation message: "Reminder scheduled!"

### 3. View Your Reminders
- All your scheduled reminders appear on the home screen
- Each reminder shows:
  - An icon (active 🔔 or inactive 🔕)
  - Title and description
  - Scheduled date and time
  - Delete button (🗑️)

### 4. Delete a Reminder
1. Tap the delete icon (🗑️) on any reminder
2. Confirm deletion in the dialog
3. The reminder and its notification will be cancelled

## Notification Details

### When Notifications Appear
- Notifications trigger at the exact scheduled time
- They work even when:
  - The app is closed
  - Your phone is locked
  - You're using other apps

### What You'll See
- A notification with:
  - Your reminder title
  - Your reminder description
  - App icon
  - Sound and vibration (based on device settings)

### Permission Requirements

**iOS/macOS:**
- When you first open the app, you'll be asked to allow notifications
- Tap "Allow" to enable notifications

**Android:**
- Android 13+ will ask for notification permission
- Tap "Allow" when prompted
- For exact alarms, the app will request the necessary permission

## Tips & Best Practices

### ✅ Do's
- ✅ Set reminders at least 1 minute in the future
- ✅ Check your device's notification settings if reminders don't appear
- ✅ Keep the app updated for the best experience
- ✅ Use descriptive titles for easy identification

### ❌ Don'ts
- ❌ Don't try to set reminders in the past (the app will warn you)
- ❌ Don't disable notification permissions if you want to receive alerts
- ❌ Don't enable battery optimization for this app (it may prevent notifications)

## Troubleshooting

### Problem: Notifications not showing up

**Solution 1:** Check App Permissions
- iOS: Settings → Notifications → Reminder App → Enable notifications
- Android: Settings → Apps → Reminder App → Notifications → Enable

**Solution 2:** Check Do Not Disturb Mode
- Make sure DND mode allows notifications from this app
- Or disable DND mode entirely

**Solution 3:** Check Battery Settings (Android)
- Go to Settings → Battery → Battery Optimization
- Find Reminder App and select "Don't optimize"

**Solution 4:** Verify the scheduled time
- Make sure the reminder is set for a future time
- Check your device's current time and timezone

### Problem: Can't add reminder

**Solution:**
- Make sure you've entered a title (required field)
- Verify the date and time are in the future
- Check that you have storage space on your device

### Problem: App crashes on launch

**Solution:**
- Restart your device
- Uninstall and reinstall the app
- Check if you're running the latest version of the app

## Features Explained

### 🔔 Notification Service
- Handles all notification scheduling and management
- Uses timezone-aware scheduling for accuracy
- Automatically initializes when the app starts

### 📅 Date & Time Picker
- User-friendly interface for selecting dates and times
- Prevents selection of past dates
- Shows formatted date/time in a readable format

### 💾 Reminder Management
- Create, view, and delete reminders
- Each reminder has a unique ID
- Reminders are displayed in a scrollable list

## Example Use Cases

1. **Meeting Reminder**
   - Title: "Team Meeting"
   - Description: "Discuss Q4 project roadmap"
   - Time: Tomorrow at 2:00 PM

2. **Medication Reminder**
   - Title: "Take Medication"
   - Description: "Blood pressure medication after lunch"
   - Time: Daily at 1:00 PM

3. **Task Reminder**
   - Title: "Submit Report"
   - Description: "Weekly project status report due"
   - Time: Friday at 5:00 PM

4. **Personal Reminder**
   - Title: "Call Mom"
   - Description: "Birthday wishes"
   - Time: Saturday at 10:00 AM

## Technical Notes

- Built with Flutter for cross-platform support
- Uses `flutter_local_notifications` package
- Supports Android, iOS, macOS, and more
- Implements Material Design 3 guidelines

## Support

For issues or questions:
1. Check the troubleshooting section above
2. Review the README.md for technical details
3. Verify your Flutter/Dart SDK versions

---

**Happy Reminding! 🔔**
