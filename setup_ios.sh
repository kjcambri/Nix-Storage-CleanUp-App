#!/bin/bash

# iOS Setup Script
# This will install CocoaPods and set up iOS dependencies

echo "🍎 Setting up iOS for Nix AI..."
echo ""

# Check if CocoaPods is installed
if ! command -v pod &> /dev/null; then
    echo "📦 Installing CocoaPods..."
    sudo gem install cocoapods
    echo ""
else
    echo "✅ CocoaPods already installed"
    echo ""
fi

# Navigate to iOS directory
cd "$(dirname "$0")/ios"

echo "📥 Installing iOS dependencies..."
pod install

echo ""
echo "✅ iOS setup complete!"
echo ""
echo "Next steps:"
echo "1. Xcode should be open with your project"
echo "2. Run: flutter run -d ios"
echo ""

