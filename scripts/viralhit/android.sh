#!/usr/bin/env bash
# Build Android de ViralHit pour l'émulateur (x86_64, release signé avec la clé de debug).
# Lancé par scripts/build/android.sh depuis src/apps/mobile (android_build). Sortie : viralhit.apk
set -euxo pipefail
export CI=1 EXPO_PUBLIC_API_URL=https://api.viralhit.app EXPO_PUBLIC_POSE_NATIVE=1
(cd ../.. && npm ci --no-audit --no-fund)
npx expo prebuild --platform android --no-install --clean
(cd android && ./gradlew assembleRelease -PreactNativeArchitectures=x86_64 --build-cache --no-daemon)
cp android/app/build/outputs/apk/release/app-release.apk viralhit.apk
