#!/bin/bash

# KLARY App Build & Run Script
# Användning: ./run.sh

set -e  # Stoppa vid fel

echo "🔨 Bygger KLARY app..."
xcodebuild -project klary-app.xcodeproj -scheme klary-app -destination 'platform=iOS Simulator,name=iPhone 16 Pro' build

echo "📱 Installerar appen på simulatorn..."
xcrun simctl install "6177D5F1-C21E-4664-AC08-5E5A907D9DE4" /Users/wifa/Library/Developer/Xcode/DerivedData/klary-app-ambvwacrmtzvgxeqmujmxpeldmmj/Build/Products/Debug-iphonesimulator/klary-app.app

echo "🚀 Startar appen..."
xcrun simctl launch "6177D5F1-C21E-4664-AC08-5E5A907D9DE4" com.wifa.klary-app

echo "✅ Appen är nu igång på simulatorn!"
