# Nix AI - Setup Verification Checklist

## ✅ Completed Setup Steps

### 1. Flutter Project Structure ✅
- [x] Flutter project initialized
- [x] `pubspec.yaml` configured with all dependencies
- [x] Project structure created (lib/, services/, screens/)
- [x] Dependencies installed successfully

### 2. Firebase Configuration ✅
- [x] Firebase project selected: `nix-ai-ff497`
- [x] `firebase_options.dart` generated
- [x] Android platform configured
- [x] iOS platform configured
- [ ] Web platform configured (still has placeholders)
- [ ] macOS platform configured (still has placeholders)

### 3. Firebase Authentication ✅
- [x] `AuthService` created with email/password auth
- [x] Login/Register UI screens implemented
- [x] Auth state management with Provider
- [ ] **ACTION REQUIRED:** Enable Email/Password in Firebase Console

### 4. Project Files ✅
- [x] `main.dart` - App entry point with Firebase initialization
- [x] `lib/services/auth_service.dart` - Authentication service
- [x] `lib/screens/auth/auth_screen.dart` - Login/Register screen
- [x] `lib/screens/home/home_screen.dart` - Home screen
- [x] `.gitignore` configured
- [x] `README.md` and `SETUP.md` created

## ⚠️ Action Items Required

### 1. Firebase Console Setup

**Enable Email/Password Authentication:**
1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Select project: `nix-ai-ff497`
3. Navigate to **Authentication** → **Sign-in method**
4. Click on **Email/Password**
5. Toggle **Enable** to ON
6. Click **Save**

**Set Up Firestore Database:**
1. In Firebase Console, go to **Firestore Database**
2. Click **Create database**
3. Choose **Start in test mode** (for development)
4. Select a location (choose closest to your users)
5. Click **Enable**

**Set Up Firestore Security Rules:**
Copy and paste these rules in Firestore → Rules:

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

### 2. Complete Firebase Configuration (Optional)

If you need Web or macOS support, run:
```bash
export PATH="$PATH:$HOME/.pub-cache/bin"
flutterfire configure --project=nix-ai-ff497
```
Then select Web and/or macOS platforms.

### 3. Test the App

Run the app to verify everything works:
```bash
flutter run
```

You should be able to:
- See the authentication screen
- Register a new account
- Sign in with your account
- See the home screen after authentication

## 📋 Core Rules Implementation Status

### 1. No Silent Deletes ⏳
- [ ] `action_jobs` collection structure defined
- [ ] Trash album system implemented
- [ ] Destructive action routing logic

### 2. Privacy First ⏳
- [ ] Image thumbnail processing (256px)
- [ ] Full-res image upload prevention
- [ ] Image compression utilities

### 3. Structured Outputs ⏳
- [ ] JSON validation for AI responses
- [ ] Error handling for malformed JSON
- [ ] Gemini API integration with JSON mode

### 4. Credit Ledger ⏳
- [ ] Credit check service
- [ ] `users/{uid}/credits` field structure
- [ ] Credit deduction logic
- [ ] Credit balance UI

## 🔄 Next Steps (Sprint 1)

1. **Complete Firebase Setup:**
   - Enable Email/Password auth
   - Set up Firestore
   - Configure security rules

2. **Test Authentication Flow:**
   - Register a test user
   - Verify login works
   - Test sign out

3. **Set Up Firestore Collections:**
   - Create user document structure
   - Set up credits field
   - Define scanSessions schema
   - Define assets schema
   - Define action_jobs schema

4. **Implement Core Rules:**
   - Credit ledger system
   - Image thumbnail processing
   - JSON validation utilities
   - Action jobs queue

## 🐛 Known Issues

1. **Dependencies:** Some packages have newer versions available but are constrained by compatibility
2. **Firebase Options:** Web and macOS still have placeholder values (not needed if not targeting those platforms)

## 📝 Notes

- The project is ready for development
- Firebase Auth is fully implemented in code
- You just need to enable it in Firebase Console
- All core Flutter/Firebase setup is complete

