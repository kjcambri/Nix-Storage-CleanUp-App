# Fix Code Signing Issue

The code signing error can be fixed directly in Xcode:

## Quick Fix in Xcode

1. **Open Xcode** (should already be open with your project)

2. **Select the Runner project** in the left navigator

3. **Select the "Runner" target** (under TARGETS)

4. **Go to "Signing & Capabilities" tab**

5. **For Debug configuration:**
   - Uncheck "Automatically manage signing"
   - Or select "None" for Team
   - This will disable code signing for simulator builds

6. **Build and Run** from Xcode (Cmd+R)

## Alternative: Run on Android

Since Android is already set up and running, you can test there:

```bash
cd "/Users/kevoncambridge/Desktop/Nix AI"
flutter run -d android
```

Android doesn't have code signing issues for emulators.

## Why This Happens

iOS requires code signing even for simulators. For development, you can:
- Disable code signing (simulator only)
- Or sign with your Apple ID (free, but requires setup)

For now, disabling code signing for simulator is the quickest solution.

