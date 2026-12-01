#!/bin/zsh
# Archives PrivacyCard and uploads it to App Store Connect.
# Needs: Xcode signed in (Settings → Accounts) to an Apple Developer Program team,
# and the app record created in App Store Connect with bundle ID dev.meertens.privacycard.
# The team comes from Secrets.xcconfig (DEVELOPMENT_TEAM); TEAM_ID=... overrides it.
# Usage: ios/tools/release.sh
set -euo pipefail
cd "$(dirname "$0")/.."
[[ -f Secrets.xcconfig ]] || { echo "Missing ios/Secrets.xcconfig (see Secrets.example.xcconfig)"; exit 1; }
TEAM_ARG=()
[[ -n "${TEAM_ID:-}" ]] && TEAM_ARG=(DEVELOPMENT_TEAM="$TEAM_ID")

xcodebuild -project PrivacyCard.xcodeproj -scheme PrivacyCard \
  -destination 'generic/platform=iOS' -archivePath build/PrivacyCard.xcarchive \
  "${TEAM_ARG[@]}" -allowProvisioningUpdates archive

xcodebuild -exportArchive -archivePath build/PrivacyCard.xcarchive \
  -exportOptionsPlist ExportOptions.plist -exportPath build/export \
  -allowProvisioningUpdates
echo "Uploaded. The build appears in App Store Connect → TestFlight after processing (~10–30 min)."
