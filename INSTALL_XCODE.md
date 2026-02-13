# Installing Xcode

## Option 1: Mac App Store (Recommended)

1. **Open Mac App Store**
   - Click the Apple menu → App Store
   - Or search for "App Store" in Spotlight

2. **Search for Xcode**
   - Type "Xcode" in the search bar
   - Click on "Xcode" by Apple

3. **Install**
   - Click "Get" or "Install"
   - Sign in with your Apple ID if prompted
   - Wait for download (this can take 30+ minutes, it's ~10-15 GB)

4. **After Installation**
   - Open Xcode once to accept the license
   - Run these commands in terminal:
     ```bash
     sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
     sudo xcodebuild -runFirstLaunch
     ```

## Option 2: Command Line (if you have mas-cli)

If you have the Mac App Store CLI tool installed:

```bash
# Install mas if you don't have it
brew install mas

# Sign in to App Store (first time only)
mas signin your-apple-id@email.com

# Install Xcode
mas install 497799835
```

## Option 3: Direct Download (Developer Account Required)

1. Go to https://developer.apple.com/download/
2. Sign in with your Apple ID
3. Download Xcode
4. Install the .xip file

## After Installation

Once Xcode is installed, run:

```bash
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
sudo xcodebuild -runFirstLaunch
```

Then install CocoaPods (required for iOS/macOS Flutter plugins):

```bash
sudo gem install cocoapods
```

## Note

**You don't need Xcode to run on Chrome/Web!** 

If you just want to test the app now, you can continue using:
```bash
flutter run -d chrome
```

Xcode is only needed if you want to:
- Test on iOS simulator
- Test on macOS desktop
- Build for iOS/macOS

## Quick Check

After installation, verify with:
```bash
xcodebuild -version
```

You should see something like:
```
Xcode 15.0
Build version 15A240d
```

