# Xcode Setup Steps

## ✅ Xcode is Opening

Xcode should now be opening with your project. Here's what to do next:

## Step 1: Install CocoaPods

**Run this in your terminal** (requires your password):
```bash
sudo gem install cocoapods
```

Or run the setup script:
```bash
cd "/Users/kevoncambridge/Desktop/Nix AI"
./setup_ios.sh
```

## Step 2: Install iOS Dependencies

After CocoaPods is installed, run:
```bash
cd "/Users/kevoncambridge/Desktop/Nix AI/ios"
pod install
cd ..
```

## Step 3: Verify in Xcode

In Xcode (which should now be open):
1. Wait for indexing to complete
2. Check that there are no red errors
3. Select a simulator (e.g., iPhone 17 Pro) from the device dropdown
4. You can build and run from Xcode, or use Flutter CLI

## Step 4: Run on iOS

**Option A: From Terminal (Recommended)**
```bash
cd "/Users/kevoncambridge/Desktop/Nix AI"
flutter run -d ios
```

**Option B: From Xcode**
1. Select a simulator from the device dropdown (top toolbar)
2. Click the Play button (▶️) or press Cmd+R

## ✅ What's Configured

- ✅ Xcode project created
- ✅ Podfile configured
- ✅ Firebase iOS config ready
- ✅ iOS simulators available

## 🔧 Troubleshooting

**"CocoaPods not installed"**
- Run: `sudo gem install cocoapods`

**"Pod install fails"**
- Make sure you're in the `ios` directory
- Run `flutter pub get` first
- Try: `pod repo update` then `pod install`

**"Xcode license not accepted"**
- Run: `sudo xcodebuild -license accept`

**"No simulators available"**
- Open Xcode → Preferences → Components
- Download iOS simulators

## 📱 Available iOS Simulators

You have these available:
- iPhone 17 Pro
- iPhone 17 Pro Max  
- iPhone Air
- iPhone 17
- iPad Pro 13-inch
- iPad Pro 11-inch
- And more...

---

**After CocoaPods is installed, you're ready to run on iOS! 🚀**

