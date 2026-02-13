# Deploy Firestore Security Rules

## Quick Deploy

### Option 1: Using Firebase Console (Recommended for first-time setup)

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Select your project: `nix-ai-ff497`
3. Navigate to **Firestore Database** → **Rules** tab
4. Copy the contents of `firestore.rules` file
5. Paste into the rules editor
6. Click **Publish**

### Option 2: Using Firebase CLI

```bash
# Make sure you're logged in
firebase login

# Deploy rules
firebase deploy --only firestore:rules
```

## Verify Rules

After deploying, test the rules:

1. Go to Firestore Database → Rules tab
2. Click **Rules Playground**
3. Test different scenarios:
   - Authenticated user reading their own data
   - Authenticated user trying to read another user's data
   - Unauthenticated user trying to read data

## Rules Overview

The security rules implement:

1. **User Authentication**: All operations require authentication
2. **User Ownership**: Users can only access their own data
3. **No Silent Deletes**: Direct deletes are blocked - must use `action_jobs`
4. **Credit Protection**: Credits can only be managed server-side
5. **Collection Access** (see `FIRESTORE_SCHEMA.md`):
   - `users/{uid}` - User profiles and credits
   - `users/{uid}/credits` - Credit ledger (Cloud Functions only)
   - `scan_sessions/{sessionId}` - Scan session data
   - `assets/{assetId}` - Digital assets
   - `action_jobs/{jobId}` - Action queue
   - `trash/{itemId}` - Trash album

## Important Notes

- Rules are in **test mode** initially - update for production
- Credits should be managed via Cloud Functions (not client-side)
- All destructive actions must route through `action_jobs`

