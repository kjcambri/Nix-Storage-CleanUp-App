#!/bin/bash

# Flutter Installation Script for macOS
# This script helps install Flutter SDK

set -e

echo "🚀 Flutter Installation Guide for Nix AI"
echo "=========================================="
echo ""

# Check if Homebrew is available
if command -v brew &> /dev/null; then
    echo "✅ Homebrew detected"
    echo ""
    echo "Installing Flutter via Homebrew (recommended)..."
    brew install --cask flutter
    echo ""
    echo "✅ Flutter installed via Homebrew"
else
    echo "📥 Manual Flutter Installation Required"
    echo ""
    echo "Homebrew not found. Please install Flutter manually:"
    echo ""
    echo "1. Download Flutter SDK:"
    echo "   Visit: https://docs.flutter.dev/get-started/install/macos"
    echo "   Or download directly:"
    echo "   https://storage.googleapis.com/flutter_infra_release/releases/stable/macos/flutter_macos_arm64_stable.zip"
    echo ""
    echo "2. Extract to a location (e.g., ~/development or ~/flutter):"
    echo "   cd ~"
    echo "   unzip ~/Downloads/flutter_macos_arm64_stable.zip"
    echo ""
    echo "3. Add Flutter to your PATH:"
    echo "   Add this line to ~/.zshrc:"
    echo "   export PATH=\"\$PATH:\$HOME/flutter/bin\""
    echo ""
    echo "4. Reload your shell:"
    echo "   source ~/.zshrc"
    echo ""
    echo "5. Run Flutter doctor to check setup:"
    echo "   flutter doctor"
    echo ""
fi

echo ""
echo "After Flutter is installed, run:"
echo "  ./setup_firebase.sh"
echo ""

