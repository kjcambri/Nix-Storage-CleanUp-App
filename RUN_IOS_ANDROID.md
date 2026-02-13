# Run on iOS & Android

## ✅ Setup Complete

- iOS project folder: ✅ Created
- Android project folder: ✅ Created
- iOS Firebase config: ✅ Configured
- Android Firebase config: ✅ Configured
- iOS Simulators: ✅ Available

## 🚀 Quick Start

### For iOS

**Step 1: Install CocoaPods** (one-time setup, requires password)
```bash
sudo gem install cocoapods
```

**Step 2: Install iOS Dependencies**
```bash
cd "/Users/kevoncambridge/Desktop/Nix AI/ios"
pod install
cd ..
```

**Step 3: Run on iOS Simulator**
```bash
cd "/Users/kevoncambridge/Desktop/Nix AI"
flutter run -d ios
```

Or launch a specific simulator first:
```bash
open -a Simulator
flutter run
```

### For Android

**Step 1: Install Android Studio**
1. Download: https://developer.android.com/studio
2. Install and open Android Studio
3. More Actions → SDK Manager
4. Install Android SDK Platform & Build Tools

**Step 2: Create Android Emulator**
1. Tools → Device Manager
2. Create Virtual Device
3. Choose device (e.g., Pixel 5)
4. Download system image (e.g., Android 13)

**Step 3: Run on Android**
```bash
cd "/Users/kevoncambridge/Desktop/Nix AI"
flutter run -d android
```

## 📱 Available iOS Simulators

You have these iOS simulators available:
- iPhone 17 Pro
- iPhone 17 Pro Max
- iPhone Air
- iPhone 17
- iPad Pro 13-inch
- iPad Pro 11-inch
- And more...

## ✅ What to Expect

After running, you should:
1. See the authentication screen
2. Be able to register/login
3. See home screen with FloatingActionButton
4. Tap button to seed database

## 🔧 Troubleshooting

**iOS: "CocoaPods not installed"**
- Run: `sudo gem install cocoapods`
- Then: `cd ios && pod install`

**Android: "No Android SDK found"**
- Install Android Studio
- Open SDK Manager and install components
- Flutter should auto-detect after installation

**Authentication fails**
- ✅ iOS config is correct
- ✅ Android config is correct
- Make sure Email/Password is enabled in Firebase Console

