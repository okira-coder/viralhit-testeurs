#!/usr/bin/env bash
# Build iOS Simulator de ViralHit (arm64, non signé).
# Lancé par scripts/build/ios.sh depuis src/apps/mobile (ios_build). Sortie : ViralHit.app
set -euxo pipefail
export CI=1 EXPO_PUBLIC_API_URL=https://api.viralhit.app EXPO_PUBLIC_POSE_NATIVE=1
(cd ../.. && npm ci --no-audit --no-fund)
npx expo prebuild --platform ios --no-install --clean
(cd ios && pod install)
WS=$(ls -d ios/*.xcworkspace | head -1); SCHEME=$(basename "$WS" .xcworkspace)
xcodebuild -workspace "$WS" -scheme "$SCHEME" -configuration Release -sdk iphonesimulator \
  -destination 'generic/platform=iOS Simulator' -derivedDataPath "$RUNNER_TEMP/dd" \
  EXCLUDED_ARCHS=x86_64 ONLY_ACTIVE_ARCH=YES CODE_SIGNING_ALLOWED=NO build
rm -rf ViralHit.app
cp -R "$(find "$RUNNER_TEMP/dd/Build/Products" -maxdepth 2 -path '*iphonesimulator/*.app' | head -1)" ViralHit.app
