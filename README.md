# privacycard

Tiny static site that hosts loyalty card barcodes for major supermarkets
(Albert Heijn, Tesco, Sainsbury's, Lidl, Carrefour, …) so shoppers can scan
to get member discounts without registering an account.

Live at https://privacycard.meertens.dev.

## Stack
- Plain static HTML/CSS with a little JS for search, favorites and full screen.
  No barcode library is loaded in the browser.
- `tools/build.mjs` draws the codes with [JsBarcode](https://github.com/lindell/JsBarcode)
  and qrcode-generator and generates one static page per card (`cards/<id>/`),
  one PNG per barcode (`images/`), the card list inside `index.html` and
  `sitemap.xml` (with image entries). The output is committed.
- Deployed via GitHub Pages (CNAME → `privacycard.meertens.dev`).

## Edit a store

All loyalty cards live in [`stores.js`](./stores.js). Update the `code`
field to change a barcode, or add a new entry to add a new supermarket. Then
regenerate the pages and images and commit the result:

```sh
cd tools && npm install && npm run build
```

A GitHub Actions check fails when `stores.js` and the generated files are out
of sync.

## Garmin watch app

A Connect IQ port for the fēnix 7 Pro (and other fēnix 7 family devices)
lives in [`garmin/`](./garmin). See [`garmin/README.md`](./garmin/README.md)
for build instructions.

## iPhone app

A native SwiftUI app lives in [`ios/`](./ios) and reads the same `stores.js`.
See [`ios/README.md`](./ios/README.md) to build, test and release it.
