# Nix AI - Firebase Setup Guide

## Step-by-Step Firebase Configuration

### 1. Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Add project" or select an existing project
3. Follow the setup wizard:
   - Enter project name (e.g., "Nix AI")
   - Enable/disable Google Analytics (optional)
   - Create the project

### 2. Install FlutterFire CLI

```bash
dart pub global activate flutterfire_cli
```

Make sure FlutterFire CLI is in your PATH:
```bash
export PATH="$PATH":"$HOME/.pub-cache/bin"
```

### 3. Configure Firebase for Flutter

From the project root directory:

```bash
flutterfire configure
```

This command will:
- List your Firebase projects
- Let you select the project
- Configure for each platform (iOS, Android, Web, macOS)
- Generate `lib/firebase_options.dart` automatically

**Note:** You'll need to have:
- iOS: Xcode installed (for iOS/macOS)
- Android: Android Studio with Android SDK (for Android)

### 4. Enable Firebase Authentication

1. In Firebase Console, go to **Authentication**
2. Click **Get Started**
3. Enable **Email/Password** sign-in method:
   - Click on "Email/Password"
   - Toggle "Enable" to ON
   - Click "Save"

### 5. Set Up Firestore Database

1. Go to **Firestore Database** in Firebase Console
2. Click **Create database**
3. Choose **Start in test mode** (for development)
4. Select a location for your database
5. Click **Enable**

### 6. Firestore Security Rules (Initial Setup)

For development, you can use these rules (update later for production):

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users can read/write their own user document
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Users can read/write their own scan sessions
    match /scanSessions/{sessionId} {
      allow read, write: if request.auth != null && 
        resource.data.userId == request.auth.uid;
    }
    
    // Users can read/write their own assets
    match /assets/{assetId} {
      allow read, write: if request.auth != null && 
        resource.data.userId == request.auth.uid;
    }
    
    // Users can read/write their own action jobs
    match /action_jobs/{jobId} {
      allow read, write: if request.auth != null && 
        resource.data.userId == request.auth.uid;
    }
  }
}
```

### 7. Install Dependencies

```bash
flutter pub get
```

### 8. Run the App

```bash
flutter run
```

## Platform-Specific Setup

### iOS Setup

1. Open `ios/Runner.xcworkspace` in Xcode
2. The `GoogleService-Info.plist` should be automatically added by `flutterfire configure`
3. If not, manually add it to the Runner target

### Android Setup

1. The `google-services.json` should be automatically added by `flutterfire configure`
2. Make sure `android/app/build.gradle` includes:
   ```gradle
   apply plugin: 'com.google.gms.google-services'
   ```
3. Make sure `android/build.gradle` includes:
   ```gradle
   dependencies {
       classpath 'com.google.gms:google-services:4.4.0'
   }
   ```

## Verification

After setup, you should be able to:
1. Run the app
2. See the authentication screen
3. Register a new account
4. Sign in with your account
5. See the home screen after authentication

## Troubleshooting

### Issue: `firebase_options.dart` not found
**Solution:** Run `flutterfire configure` again

### Issue: Authentication not working
**Solution:** 
- Verify Email/Password is enabled in Firebase Console
- Check that `firebase_options.dart` has correct values
- Ensure you're using the correct Firebase project

### Issue: Build errors
**Solution:**
- Run `flutter clean`
- Run `flutter pub get`
- Run `flutterfire configure` again
- Rebuild the app

## Next Steps

After Firebase Auth is set up:
1. Test user registration and login
2. Set up Firestore collections structure
3. Implement credit system
4. Integrate Gemini AI API

