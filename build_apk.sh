#!/bin/bash

# CalorieTrack APK Build Script
# Dieses Skript baut die APK direkt auf dem Server

echo "🚀 CalorieTrack APK Builder"
echo "============================"

# Prüfe ob Flutter installiert ist
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter nicht gefunden. Installiere Flutter..."
    
    # Flutter SDK herunterladen
    cd ~
    wget https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_3.16.0-stable.tar.xz
    tar xf flutter_linux_3.16.0-stable.tar.xz
    export PATH="$PATH:$HOME/flutter/bin"
    
    # Android SDK Setup (vereinfacht)
    echo "⚠️  Android SDK wird benötigt für Build"
    echo "   Bitte manuell installieren oder GitHub Actions nutzen"
    exit 1
fi

echo "✅ Flutter gefunden: $(flutter --version | head -1)"

# In Projektordner wechseln
cd "$(dirname "$0")"

echo ""
echo "📦 Installiere Dependencies..."
flutter pub get

echo ""
echo "🔧 Generiere Code (Drift, Riverpod)..."
flutter pub run build_runner build --delete-conflicting-outputs

echo ""
echo "🔨 Baue Release APK..."
flutter build apk --release

echo ""
echo "✅ Build abgeschlossen!"
echo ""
echo "📱 APK Location:"
echo "   build/app/outputs/flutter-apk/app-release.apk"
echo ""
echo "📋 Dateigröße:"
ls -lh build/app/outputs/flutter-apk/app-release.apk
