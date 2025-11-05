# 🔔 Notification Setup Guide

## What I Fixed

Your notification code was missing several critical configurations. Here's what I added:

### ✅ Android Configuration

1. **Added Permissions** in `android/app/src/main/AndroidManifest.xml`:
   - `POST_NOTIFICATIONS` - Required for Android 13+
   - `SCHEDULE_EXACT_ALARM` - For exact timing
   - `USE_EXACT_ALARM` - Alternative exact alarm permission
   - `RECEIVE_BOOT_COMPLETED` - Restore notifications after reboot
   - `VIBRATE` - Vibration support
   - `WAKE_LOCK` - Wake device for notifications

2. **Added Notification Receivers**:
   - `ScheduledNotificationReceiver` - Handles scheduled notifications
   - `ScheduledNotificationBootReceiver` - Restores notifications after device restart

3. **Updated NotificationService**:
   - Added runtime permission requests for Android 13+
   - Added iOS permission requests
   - Fixed deprecated `androidAllowWhileIdle` parameter
   - Added proper notification channel configuration

### ✅ iOS Configuration (if needed)

The code now includes iOS notification setup. If testing on iOS, you'll need to:
1. Open `ios/Runner/Info.plist`
2. Add notification permissions (already handled in code)

---

## 🧪 How to Test

### Step 1: Clean and Rebuild
```bash
flutter clean
flutter pub get
flutter run
```

### Step 2: Test Immediate Notification
1. Open the app
2. Click the **bell icon** (🔔) in the top-right corner
3. You should see a notification immediately
4. If you see it, notifications are working! ✅

### Step 3: Test Scheduled Notification
1. Add a new task
2. Set a deadline for **2-3 minutes from now**
3. Wait for the deadline
4. You should receive a notification at the scheduled time

---

## 🐛 Troubleshooting

### Android Issues

#### 1. **No notification appears**
- **Check Settings**: Go to Settings → Apps → todolistapp → Notifications
- Make sure notifications are **enabled**
- Check that the app has notification permission

#### 2. **Permission denied**
- On Android 13+, the app should ask for permission on first launch
- If it doesn't, manually grant permission in Settings

#### 3. **Scheduled notifications don't work**
- Check battery optimization: Settings → Apps → todolistapp → Battery
- Set to "Unrestricted" or "Not optimized"
- Some manufacturers (Xiaomi, Huawei, Samsung) have aggressive battery savers

#### 4. **Notifications work but not at exact time**
- Go to Settings → Apps → todolistapp → Alarms & reminders
- Enable "Allow setting alarms and reminders"

### Windows/Desktop Issues

**Note**: `flutter_local_notifications` has limited support for Windows. For desktop:
- Consider using `win_toast` package for Windows
- Or use web notifications API
- Desktop notifications require different setup

---

## 📱 Platform-Specific Notes

### Android
- ✅ Fully supported
- Requires Android 6.0+ (API 23+)
- Android 13+ requires runtime permission

### iOS
- ✅ Fully supported
- Requires iOS 10+
- Permission dialog shows automatically

### Windows
- ⚠️ Limited support
- Consider alternative packages

### Web
- ⚠️ Requires browser notification API
- Different implementation needed

---

## 🔍 Verify Permissions

### Android (via ADB)
```bash
# Check if notification permission is granted
adb shell dumpsys package com.example.todolistapp | grep POST_NOTIFICATIONS

# Check scheduled alarms
adb shell dumpsys alarm | grep todolistapp
```

### Check in Code
The app now automatically requests permissions on startup. Watch the console for any permission errors.

---

## 📝 Additional Tips

1. **Test on Real Device**: Emulators sometimes have notification issues
2. **Check Notification Settings**: Always verify app has notification permission
3. **Battery Optimization**: Disable for reliable scheduled notifications
4. **Manufacturer Settings**: Some phones (Xiaomi, Oppo) need extra settings

---

## 🎯 Next Steps

If notifications still don't work:

1. **Check Console Logs**: Look for permission errors
2. **Test on Different Device**: Try another phone/emulator
3. **Verify Time Zone**: Make sure timezone package is working
4. **Check Notification Channel**: Android requires proper channel setup

---

## 📚 Resources

- [flutter_local_notifications docs](https://pub.dev/packages/flutter_local_notifications)
- [Android notification guide](https://developer.android.com/develop/ui/views/notifications)
- [iOS notification guide](https://developer.apple.com/documentation/usernotifications)

