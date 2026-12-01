# PrivacyCard for iPhone

A native SwiftUI app showing the same loyalty cards as
[privacycard.meertens.dev](https://privacycard.meertens.dev). It reads the website's
[`../stores.js`](../stores.js) at build time, so editing that file updates both.

- Barcodes (CODE128) and QR codes are drawn on-device with Core Image; works offline.
- Full screen view turns brightness up and keeps the screen awake; tap the code to rotate it.
- Search (top of the list), copy number, "worked / didn't work" reports, About screen.
- Searches and reports are sent anonymously to the Lambda in [`../backend`](../backend); nothing else leaves the phone. No third-party code.
- iOS 17+, iPhone only. Bundle ID `dev.meertens.privacycard`.

## Layout
```
ios/
├── PrivacyCard.xcodeproj
├── PrivacyCard/          # app sources, assets, PrivacyInfo.xcprivacy
├── PrivacyCardTests/     # unit tests, incl. decoding every barcode back with Vision
├── PrivacyCardUITests/   # UI flows; also produces App Store screenshots
├── appstore/             # listing text + screenshots for App Store Connect
├── tools/make_icon.py    # draws the app icon
└── tools/release.sh      # archive + upload to App Store Connect
```

## Setup
Copy `Secrets.example.xcconfig` to `Secrets.xcconfig` and fill in the feedback URL and your Apple
team ID. That file is git-ignored. Without it the app still builds and runs, with feedback off.

## Test
```bash
xcodebuild -project PrivacyCard.xcodeproj -scheme PrivacyCard -destination 'platform=iOS Simulator,name=iPhone 17 Pro Max' -derivedDataPath build -resultBundlePath build/ui.xcresult test
```
Screenshots are kept as test attachments; export them with
`xcrun xcresulttool export attachments --path build/ui.xcresult --output-path build/shots`.

## Release
1. Join the Apple Developer Program and sign in to Xcode → Settings → Accounts.
2. In App Store Connect, create the app with bundle ID `dev.meertens.privacycard`.
3. `tools/release.sh` archives, signs (team from `Secrets.xcconfig`) and uploads the build.
4. Fill in the listing from [`appstore/LISTING.md`](appstore/LISTING.md), pick the build, submit for review.
