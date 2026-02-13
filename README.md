# Nix AI - The Zero-Waste Digital Agent

A Flutter application for managing digital assets with AI-powered organization and zero-waste principles.

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (>=3.0.0)
- Dart SDK (>=3.0.0)
- Firebase project set up
- FlutterFire CLI installed globally

### Installation

1. **Install Flutter dependencies:**
   ```bash
   flutter pub get
   ```

2. **Set up Firebase:**
   
   Install FlutterFire CLI if you haven't already:
   ```bash
   dart pub global activate flutterfire_cli
   ```
   
   Configure Firebase for your project:
   ```bash
   flutterfire configure
   ```
   
   This will:
   - Connect to your Firebase project
   - Generate `lib/firebase_options.dart` with your project's configuration
   - Set up platform-specific configuration files

3. **Enable Firebase Authentication:**
   - Go to Firebase Console → Authentication
   - Enable "Email/Password" sign-in method

4. **Run the app:**
   ```bash
   flutter run
   ```

## 📁 Project Structure

```
lib/
├── main.dart                 # App entry point
├── firebase_options.dart     # Firebase configuration (auto-generated)
├── services/
│   └── auth_service.dart     # Firebase Auth service
├── screens/
│   ├── auth/
│   │   └── auth_screen.dart  # Login/Register screen
│   └── home/
│       └── home_screen.dart  # Main home screen
├── models/                   # Data models (to be added)
├── utils/                    # Utility functions (to be added)
└── constants/                # App constants (to be added)
```

## 🔥 Firebase Setup

### Authentication

The app uses Firebase Authentication with email/password. Make sure to:

1. Enable Email/Password authentication in Firebase Console
2. Configure authentication providers as needed
3. Set up authentication rules in Firestore (if using)

### Firestore Database

Expected collections:
- `users/{uid}` - User profiles and credits
- `scanSessions/{sessionId}` - Scan session data
- `assets/{assetId}` - Digital assets
- `action_jobs/{jobId}` - Action queue for destructive operations

## 🎯 Core Rules

1. **No Silent Deletes:** All destructive actions must route through `action_jobs` collection or system "Trash" album
2. **Privacy First:** Never upload full-res images. Only use 256px thumbnails
3. **Structured Outputs:** All AI responses must be valid JSON to prevent app crashes
4. **Credit Ledger:** Check `users/{uid}/credits` before running any AI command

## 🛠️ Development

### Running the app

```bash
# Development
flutter run

# Release build
flutter build apk  # Android
flutter build ios  # iOS
```

### Code Generation

If using JSON serialization:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

## 📝 Next Steps

- [ ] Set up Firestore models and services
- [ ] Implement credit system
- [ ] Integrate Gemini 3 Flash API
- [ ] Build asset scanning functionality
- [ ] Implement action_jobs queue system
- [ ] Add image thumbnail processing

## 📄 License

[Your License Here]

