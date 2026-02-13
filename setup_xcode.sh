#!/bin/bash

# Xcode Setup Script for Flutter
# Run this script in your terminal to complete Xcode setup

echo "🔧 Setting up Xcode for Flutter development..."
echo ""

# 1. Accept Xcode license
echo "1. Accepting Xcode license..."
sudo xcodebuild -license accept

# 2. Set Xcode path
echo ""
echo "2. Setting Xcode developer path..."
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer

# 3. Run first launch
echo ""
echo "3. Running Xcode first launch..."
sudo xcodebuild -runFirstLaunch

# 4. Install CocoaPods
echo ""
echo "4. Installing CocoaPods..."
sudo gem install cocoapods

echo ""
echo "✅ Xcode setup complete!"
echo ""
echo "Run 'flutter doctor' to verify everything is working."

