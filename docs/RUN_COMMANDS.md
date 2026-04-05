# Flutter Run Commands

This document summarizes the common commands to manage and run your Flutter application on different devices and platforms.

## Device Management

### List Connected Devices
Check which devices (physical or simulators) are currently recognized by Flutter.
```bash
flutter devices
```

### List Available Emulators
Check for Android and iOS emulators that can be launched.
```bash
flutter emulators
```

### Launch an Emulator
Launch a specific emulator using its ID (e.g., `apple_ios_simulator` or a Pixel ID).
```bash
flutter emulators --launch <emulator_id>
```

---

## Running the Application

### Run on Default Device
Runs the app on the first available device detected.
```bash
flutter run
```

### Run on a Specific Device ID
Use the unique ID from `flutter devices`.
```bash
flutter run -d <device_id>
```

### Platform-Specific Shortcuts
Flutter provides shortcuts for common platforms:
- **iOS Simulator/Device**: `flutter run -d ios`
- **Android Emulator/Device**: `flutter run -d android`
- **Web (Chrome)**: `flutter run -d chrome`
- **macOS Desktop**: `flutter run -d macos`

---

## Project-Specific Commands

### iPhone 17 Pro Simulator
To run specifically on the current project's iPhone 17 Pro simulator:
```bash
flutter run -d 929BC342-F3A6-464E-8414-90B3E86192F2
```

### Interactive Commands (While Running)
Once the app is running, you can use these keys in the terminal:
- `r`: **Hot Reload** (Syncs code changes without restarting the app)
- `R`: **Hot Restart** (Restarts the app from the beginning)
- `q`: **Quit** (Stops the application)
- `d`: **Detach** (Stops the terminal session but keeps the app running)
