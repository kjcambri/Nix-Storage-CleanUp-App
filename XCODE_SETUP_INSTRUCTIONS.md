# Xcode Setup Instructions

## ✅ Xcode is Installed (Version 26.2)

Now you need to complete the setup. Run these commands **in your terminal** (they require your password):

### Quick Setup (Run the script)

```bash
cd "/Users/kevoncambridge/Desktop/Nix AI"
./setup_xcode.sh
```

This will:
1. Accept Xcode license
2. Set Xcode developer path
3. Run first launch
4. Install CocoaPods

### Manual Setup (If script doesn't work)

Run these commands one by one:

```bash
# 1. Accept Xcode license
sudo xcodebuild -license accept

# 2. Set Xcode developer path
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer

# 3. Run first launch
sudo xcodebuild -runFirstLaunch

# 4. Install CocoaPods
sudo gem install cocoapods
```

### Verify Setup

After running the commands, verify with:

```bash
flutter doctor
```

You should see:
- ✅ Xcode - develop for iOS and macOS

## ⚠️ Important: Fix Authentication First!

**Before testing on iOS/macOS, fix the web authentication issue:**

The web Firebase config has placeholder values. Run this to fix it:

```bash
cd "/Users/kevoncambridge/Desktop/Nix AI"
export PATH="$PATH:$HOME/.pub-cache/bin"
flutterfire configure --project=nix-ai-ff497 --platforms=web
```

When prompted to override `firebase_options.dart`, type `yes`.

This will fix the authentication issue when running on Chrome/web.

## After Setup

Once Xcode is configured, you can run on:
- **iOS Simulator**: `flutter run -d ios`
- **macOS Desktop**: `flutter run -d macos`
- **Chrome (Web)**: `flutter run -d chrome` (after fixing web config)

