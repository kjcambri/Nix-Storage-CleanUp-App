# iOS & Android Setup Guide

## ✅ Current Status

- **iOS Firebase Config**: ✅ Configured
- **Android Firebase Config**: ✅ Configured
- **Xcode**: ✅ Installed (26.2)
- **CocoaPods**: ⏳ Needs installation
- **Android SDK**: ⏳ Needs installation

## iOS Setup

### 1. Install CocoaPods

Run in terminal:
```bash
sudo gem install cocoapods
```

### 2. Install iOS Dependencies

```bash
cd "/Users/kevoncambridge/Desktop/Nix AI"
cd ios
pod install
cd ..
```

### 3. Run on iOS Simulator

First, list available simulators:
```bash
flutter emulators
```

Then run:
```bash
flutter run -d ios
```

Or launch a specific simulator:
```bash
open -a Simulator
flutter run
```

## Android Setup

### 1. Install Android Studio

1. Download from: https://developer.android.com/studio
2. Install Android Studio
3. Open Android Studio → More Actions → SDK Manager
4. Install:
   - Android SDK Platform
   - Android SDK Build-Tools
   - Android SDK Command-line Tools

### 2. Set Android SDK Path

After installation, Flutter should auto-detect it. If not:
```bash
flutter config --android-sdk /path/to/android/sdk
```

### 3. Create Android Emulator

1. Open Android Studio
2. Tools → Device Manager
3. Create Virtual Device
4. Choose a device (e.g., Pixel 5)
5. Download a system image (e.g., Android 13)
6. Finish setup

### 4. Run on Android

```bash
flutter run -d android
```

## Quick Test

After setup, test authentication:

1. **iOS**: `flutter run -d ios`
2. **Android**: `flutter run -d android`

Both should:
- Show login/register screen
- Allow you to create an account
- Navigate to home screen after login
- Show FloatingActionButton to seed database

## Firebase Config Status

✅ **iOS Config**: Already configured with real values
✅ **Android Config**: Already configured with real values
⚠️ **Web Config**: Has placeholders (but won't be used)

Since you're only using iOS/Android, the web placeholder config won't affect anything.

