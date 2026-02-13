#!/bin/bash

# Nix AI - Firebase Setup Script
# Run this script after Flutter is installed and in your PATH

set -e

echo "🔥 Setting up Firebase for Nix AI..."
echo ""

# Check if Flutter is installed
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter is not installed or not in your PATH."
    echo "Please install Flutter first: https://flutter.dev/docs/get-started/install"
    exit 1
fi

echo "✅ Flutter found: $(flutter --version | head -n 1)"
echo ""

# Install FlutterFire CLI
echo "📦 Installing FlutterFire CLI..."
flutter pub global activate flutterfire_cli

# Add pub cache to PATH if not already there
export PATH="$PATH":"$HOME/.pub-cache/bin"

# Verify FlutterFire CLI installation
if ! command -v flutterfire &> /dev/null; then
    echo "⚠️  FlutterFire CLI installed, but not in PATH."
    echo "Adding to PATH for this session..."
    export PATH="$PATH":"$HOME/.pub-cache/bin"
fi

echo "✅ FlutterFire CLI installed"
echo ""

# Install Flutter dependencies
echo "📥 Installing Flutter dependencies..."
flutter pub get

echo ""
echo "🔧 Configuring Firebase..."
echo "This will open an interactive session to connect your Firebase project."
echo ""

# Run FlutterFire configure
flutterfire configure

echo ""
echo "✅ Firebase configuration complete!"
echo ""
echo "Next steps:"
echo "1. Enable Email/Password authentication in Firebase Console"
echo "2. Set up Firestore database"
echo "3. Run 'flutter run' to start the app"
echo ""

