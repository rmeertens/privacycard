# App Store Connect listing: PrivacyCard

Paste these into App Store Connect → Apps → PrivacyCard.

## App information
| Field | Value |
|---|---|
| Name | PrivacyCard |
| Subtitle (≤30) | Loyalty prices, no sign-up |
| Bundle ID | dev.meertens.privacycard |
| SKU | privacycard-ios |
| Primary category | Lifestyle |
| Secondary category | Shopping |
| Content rights | Your call: the app shows retailers' names and card numbers |
| Age rating | All questions "None" / "No" → 4+ |
| Price | Free |
| Availability | United Kingdom, Netherlands, Belgium |

## Version 1.0
**Promotional text (≤170)**
Show a supermarket loyalty barcode at the till and get member prices — no account, no app per shop, no email address.

**Description**
PrivacyCard puts shareable supermarket loyalty barcodes in one place, so you get member prices at the till without signing up for yet another programme.

• Pick a shop, tap Full screen, scan.
• Full screen turns your brightness up so the scanner reads the code first time.
• Barcodes and QR codes are drawn on your phone. Works offline.
• Tell others whether a card worked at the till.
• Search across all cards. Can't find your shop? Your search tells us which card to add next.
• No accounts and no tracking. Searches and card reports are sent anonymously.

Cards for shops in the UK, the Netherlands and Belgium, with more on the way.

PrivacyCard is an independent project and is not affiliated with, endorsed by or sponsored by any of the retailers listed. Store and programme names belong to their owners.

**Keywords (≤100)**
loyalty,card,barcode,supermarket,discount,privacy,clubcard,bonuskaart,member prices,no signup

**Support URL** https://privacycard.meertens.dev/about.html
**Marketing URL** https://privacycard.meertens.dev
**Privacy policy URL** https://privacycard.meertens.dev/privacy.html  ← deploy `privacy.html` first
**Copyright** 2026 Roland Meertens

## App Privacy
Data collection: **"Yes, we collect data from this app."** Then declare exactly these two,
matching `PrivacyInfo.xcprivacy`:

| Data type | Used for | Linked to identity | Used for tracking |
|---|---|---|---|
| Search History | Analytics | No | No |
| Usage Data → Product Interaction ("worked / didn't work" reports) | Analytics | No | No |

Resulting label: "Data Not Linked to You: Search History, Usage Data".

## Export compliance
`ITSAppUsesNonExemptEncryption = NO` is already in Info.plist, so no questions are asked per build.

## Screenshots
`screenshots/iphone-6.9-*.png` are 1320×2868 (6.9" display, the one required iPhone size).
App Store Connect now asks for 6.3" iPhone screenshots (1206×2622): use `screenshots/iphone-6.3-*.png`
(taken on an iPhone 17 Pro simulator). Uploaded order: 01-list, 02-card, 07-report, 03-fullscreen, 04-qr.
The app is iPhone-only, so no iPad screenshots are needed.
Regenerate them with the UI tests (see `ios/README.md`).

## Notes for App Review
PrivacyCard shows barcodes for supermarket loyalty programmes that issue cards without
registration, so shoppers can get member prices without creating an account. No login is
needed to review the app: open any card and tap Full screen. The only network traffic is an
anonymous POST of search text and "worked / didn't work" taps to our own endpoint (see privacy policy). It is not affiliated with the listed retailers, and says so on the About screen.

## Review risk to be aware of
App Review may object under guideline 5.2 (third-party intellectual property) because the app
uses retailers' names and brand colours, and may ask for proof that sharing these card numbers is
allowed. The website has the same exposure; the App Store is just stricter about it.
