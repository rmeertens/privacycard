// Generates the crawlable parts of the site from stores.js:
//   images/<name>-barcode.png   one real image per card (Google Images)
//   cards/<id>/index.html       one static page per card
//   index.html                  static card list between the cards:start/end markers
//   sitemap.xml                 pages, blog posts found in blog/ and image entries
//   tools/lastmod.json          when each page's content last changed, for the sitemap
// The words on the card pages are in page-text.mjs.
//   api/v1/cards.json           the card list as data, which the iPhone app checks for changes
// Run `npm install && npm run build` in tools/ after editing stores.js.
import fs from 'node:fs';
import path from 'node:path';
import vm from 'node:vm';
import zlib from 'node:zlib';
import { createRequire } from 'node:module';
import { fileURLToPath } from 'node:url';
import { createHash } from 'node:crypto';
import { Resvg } from '@resvg/resvg-js';
import { pageText, customIds } from './page-text.mjs';

const require = createRequire(import.meta.url);
const JsBarcode = require('jsbarcode');
const qrcode = require('qrcode-generator');

const TOOLS = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.dirname(TOOLS);
const SITE = 'https://privacycard.meertens.dev';
const FONT = path.join(TOOLS, 'fonts', 'IBMPlexMono-Regular.ttf');

// stores.js and site.js are browser scripts; run them against a stub window.
const sandbox = { window: {}, document: { getElementById: () => null }, localStorage: null };
vm.createContext(sandbox);
for (const f of ['stores.js', 'site.js']) {
  vm.runInContext(fs.readFileSync(path.join(ROOT, f), 'utf8'), sandbox, { filename: f });
}
const STORES = sandbox.window.STORES;
const PC = sandbox.window.PC;
const esc = PC.escape;

const isQR = s => (s.format || '').toUpperCase() === 'QR';
const codeWord = s => (isQR(s) ? 'QR code' : 'barcode');
const slug = t => t.normalize('NFKD').replace(/[\u0300-\u036f]/g, '').toLowerCase()
  .replace(/&/g, ' and ').replace(/[^a-z0-9]+/g, '-').replace(/^-+|-+$/g, '');

// "Tesco Clubcard", but "Air Miles" rather than "Air Miles Air Miles".
function fullName(s) {
  return s.program.toLowerCase().includes(s.name.toLowerCase()) ? s.program : `${s.name} ${s.program}`;
}

// "the Netherlands and Belgium"
function placeName(s) {
  return s.country.split('/').map(c => c.trim())
    .map(c => (/^(Netherlands|United )/.test(c) ? 'the ' + c : c)).join(' and ');
}

// The images are black on white, so an 8-bit greyscale PNG is a tenth of the size of RGBA.
function png(svg, width) {
  const img = new Resvg(svg, {
    background: '#ffffff',
    fitTo: { mode: 'width', value: width },
    font: { fontFiles: [FONT], loadSystemFonts: false, defaultFontFamily: 'IBM Plex Mono' }
  }).render();
  const { width: w, height: h, pixels } = img;
  const grey = pixels.every((v, i) => i % 4 === 3 || v === pixels[i - (i % 4)]);
  if (!grey) return img.asPng();
  const raw = Buffer.alloc((w + 1) * h);
  for (let y = 0; y < h; y++) {
    for (let x = 0; x < w; x++) raw[y * (w + 1) + 1 + x] = pixels[(y * w + x) * 4];
  }
  const chunk = (type, data) => {
    const body = Buffer.concat([Buffer.from(type), data]);
    const out = Buffer.alloc(body.length + 8);
    out.writeUInt32BE(data.length, 0);
    body.copy(out, 4);
    out.writeUInt32BE(zlib.crc32(body), body.length + 4);
    return out;
  };
  const head = Buffer.alloc(13);
  head.writeUInt32BE(w, 0);
  head.writeUInt32BE(h, 4);
  head[8] = 8; // bit depth, colour type 0 (greyscale)
  return Buffer.concat([
    Buffer.from([0x89, 0x50, 0x4e, 0x47, 0x0d, 0x0a, 0x1a, 0x0a]),
    chunk('IHDR', head),
    chunk('IDAT', zlib.deflateSync(raw, { level: 9 })),
    chunk('IEND', Buffer.alloc(0))
  ]);
}

// Bar pattern as one compact SVG path, one unit per module.
function runs(bits, y) {
  let d = '';
  for (let i = 0; i < bits.length; i++) {
    if (bits[i] !== '1') continue;
    let j = i;
    while (bits[j + 1] === '1') j++;
    d += `M${i} ${y}h${j - i + 1}v1H${i}z`;
    i = j;
  }
  return d;
}

function barcodeBits(s) {
  const target = {};
  JsBarcode(target, s.code, { format: s.format || 'CODE128', flat: true });
  return target.encodings.map(e => e.data).join('');
}

function qrRows(s) {
  const qr = qrcode(0, 'M');
  qr.addData(s.code);
  qr.make();
  const n = qr.getModuleCount();
  const rows = [];
  for (let r = 0; r < n; r++) {
    let row = '';
    for (let c = 0; c < n; c++) row += qr.isDark(r, c) ? '1' : '0';
    rows.push(row);
  }
  return rows;
}

// Small inline code for a home page tile.
function tileSvg(s) {
  if (isQR(s)) {
    const rows = qrRows(s);
    return `<svg viewBox="0 0 ${rows.length} ${rows.length}" aria-hidden="true"><path fill="#1a1813" d="${rows.map(runs).join('')}"/></svg>`;
  }
  const bits = barcodeBits(s);
  return `<svg viewBox="0 0 ${bits.length} 1" preserveAspectRatio="none" aria-hidden="true"><path fill="#1a1813" d="${runs(bits, 0)}"/></svg>`;
}

function rects(bits, x0, y0, unit, h) {
  let out = '';
  for (let i = 0; i < bits.length; i++) {
    if (bits[i] !== '1') continue;
    let j = i;
    while (bits[j + 1] === '1') j++;
    out += `<rect x="${x0 + i * unit}" y="${y0}" width="${(j - i + 1) * unit}" height="${h}"/>`;
    i = j;
  }
  return out;
}

// Site logo, name and address for the lower-left of every code image, so people who
// find one on Google Images know where it came from. It sits below the white margin
// scanners need around the code. Greys only, to keep the PNGs 8-bit greyscale.
const BRAND_H = 76;
const brand = y => `<g transform="translate(24 ${y + 8})">` +
  `<path fill="#111" transform="scale(2)" d="M0 0h2v22H0zm4 0h1v22H4zm3 0h3v22H7zm5 0h1v22h-1zm3 0h2v22h-2zm4 0h1v22h-1zm3 0h1v22h-1zm2 0h2v22h-2z"/>` +
  `<text x="68" y="20" fill="#111" font-family="IBM Plex Mono" font-size="28">PrivacyCard</text>` +
  `<text x="68" y="43" fill="#555" font-family="IBM Plex Mono" font-size="20">${SITE.replace('https://', '')}</text></g>`;

// White image with the code and, when it is short enough to type, the number below it.
function codeSvg(s) {
  const label = PC.groupDigits(s.code);
  const fontSize = 40;
  const labelWidth = label.length * fontSize * 0.6;
  let bodyW, bodyH, body;
  const pad = 60;
  if (isQR(s)) {
    const rows = qrRows(s);
    const unit = 16;
    bodyW = bodyH = rows.length * unit;
    body = rows.map((row, r) => rects(row, pad, pad + r * unit, unit, unit)).join('');
  } else {
    const bits = barcodeBits(s);
    const unit = 6;
    bodyW = bits.length * unit;
    bodyH = 300;
    body = rects(bits, pad, pad, unit, bodyH);
  }
  const showLabel = labelWidth <= bodyW + pad;
  const w = bodyW + pad * 2;
  const codeH = bodyH + pad * 2 + (showLabel ? fontSize + 24 : 0);
  const h = codeH + BRAND_H;
  const text = showLabel
    ? `<text x="${w / 2}" y="${pad + bodyH + 24 + fontSize * 0.8}" font-family="IBM Plex Mono" font-size="${fontSize}" text-anchor="middle">${esc(label)}</text>`
    : '';
  return {
    width: w,
    height: h,
    svg: `<svg xmlns="http://www.w3.org/2000/svg" width="${w}" height="${h}" viewBox="0 0 ${w} ${h}"><rect width="${w}" height="${h}" fill="#fff"/><g fill="#000">${body}${text}</g>${brand(codeH)}</svg>`
  };
}

function write(rel, data) {
  const file = path.join(ROOT, rel);
  fs.mkdirSync(path.dirname(file), { recursive: true });
  fs.writeFileSync(file, data);
}

const HEAD_COMMON = `  <meta name="theme-color" content="#f2eee5" />
  <link rel="sitemap" type="application/xml" href="/sitemap.xml" />
  <link rel="icon" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 32 32'%3E%3Crect width='32' height='32' rx='6' fill='%23f2eee5'/%3E%3Cpath d='M6 8h2v16H6zm4 0h1v16h-1zm3 0h3v16h-3zm5 0h1v16h-1zm3 0h2v16h-2zm4 0h1v16h-1z' fill='%231a1813'/%3E%3C/svg%3E" />
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Archivo:wdth,wght@62..125,400..800&amp;family=IBM+Plex+Mono:wght@400;600&amp;display=swap" />
  <link rel="stylesheet" href="/style.css" />
  <!-- Google tag (gtag.js) -->
  <script async src="https://www.googletagmanager.com/gtag/js?id=G-XXWYNZC7YH"></script>
  <script>
    window.dataLayer = window.dataLayer || [];
    function gtag(){dataLayer.push(arguments);}
    gtag('js', new Date());
    gtag('config', 'G-XXWYNZC7YH');
  </script>`;

const jsonLd = obj => `<script type="application/ld+json">${JSON.stringify(obj).replace(/</g, '\\u003c')}</script>`;

// ─── Images ───────────────────────────────────────────────────────
fs.rmSync(path.join(ROOT, 'images'), { recursive: true, force: true });
fs.rmSync(path.join(ROOT, 'cards'), { recursive: true, force: true });

const used = new Set();
const cards = STORES.map(s => {
  let base = `${slug(fullName(s))}-${slug(codeWord(s))}`;
  if (used.has(base)) base = `${slug(fullName(s))}-${slug(PC.primaryCountry(s))}-${slug(codeWord(s))}`;
  if (used.has(base)) base = `${s.id}-${slug(codeWord(s))}`;
  if (used.has(base)) throw new Error(`Duplicate image name for ${s.id}`);
  used.add(base);
  const img = codeSvg(s);
  const file = `images/${base}.png`;
  write(file, png(img.svg, img.width));
  const title = `${fullName(s)} ${codeWord(s)}`;
  return {
    s,
    title,
    url: `/cards/${s.id}/`,
    image: `/${file}`,
    width: img.width,
    height: img.height,
    alt: `${title} to scan at the till in ${placeName(s)}`
  };
});

// Share image for the home page, about and privacy.
{
  const bits = (() => { const t = {}; JsBarcode(t, 'PRIVACYCARD', { format: 'CODE128' }); return t.encodings[0].data; })();
  const unit = 5;
  const bw = bits.length * unit;
  write('images/privacycard.png', png(
    `<svg xmlns="http://www.w3.org/2000/svg" width="1200" height="630" viewBox="0 0 1200 630"><rect width="1200" height="630" fill="#f2eee5"/>` +
    `<rect x="${600 - bw / 2 - 50}" y="90" width="${bw + 100}" height="300" rx="16" fill="#fff"/>` +
    `<g fill="#1a1813">${rects(bits, 600 - bw / 2, 130, unit, 220)}` +
    `<text x="600" y="490" font-family="IBM Plex Mono" font-size="72" text-anchor="middle">PrivacyCard</text>` +
    `<text x="600" y="550" font-family="IBM Plex Mono" font-size="30" text-anchor="middle">Member prices. No membership.</text></g></svg>`, 1200));
}

// ─── Card pages ───────────────────────────────────────────────────
const known = new Set(STORES.map(s => s.id));
for (const id of customIds) if (!known.has(id)) throw new Error(`page-text.mjs has text for ${id}, which is not in stores.js`);

for (const c of cards) {
  c.text = pageText(c.s, {
    fullName: fullName(c.s),
    placeName: placeName(c.s),
    isQR: isQR(c.s),
    repeated: cards.some(o => o !== c && fullName(o.s) === fullName(c.s)),
    esc
  });
}
for (const key of ['title', 'description']) {
  const seen = new Map();
  for (const c of cards) {
    const v = c.text[key];
    if (seen.has(v)) throw new Error(`${c.s.id} and ${seen.get(v)} have the same ${key}: ${v}`);
    seen.set(v, c.s.id);
  }
}

// Cards from countries with few cards get few links from "more cards in this country", and Google visits
// pages with few links last. Every page therefore also links to some of those, each time the next ones.
const perCountry = {};
for (const c of cards) (perCountry[PC.primaryCountry(c.s)] ??= []).push(c);
const fewLinks = cards.filter(c => perCountry[PC.primaryCountry(c.s)].length <= 12);
const ELSEWHERE = 5;

function elsewhere(c, i, skip) {
  const picked = [];
  for (let k = 0; k < fewLinks.length && picked.length < ELSEWHERE; k++) {
    const o = fewLinks[(i * ELSEWHERE + k) % fewLinks.length];
    if (PC.primaryCountry(o.s) !== PC.primaryCountry(c.s) && !skip.includes(o)) picked.push(o);
  }
  return picked;
}

function cardPage(c, i) {
  const s = c.s;
  const t = c.text;
  const qr = isQR(s);
  const desc = t.description;
  const abs = SITE + c.url;
  const absImg = SITE + c.image;
  const abroad = cards.filter(o => o !== c && fullName(o.s) === fullName(s));

  const country = PC.primaryCountry(s);
  const pool = cards.filter(o => o !== c && PC.primaryCountry(o.s) === country);
  const from = pool.findIndex(o => cards.indexOf(o) > i);
  const related = (from < 0 ? pool : pool.slice(from).concat(pool.slice(0, from))).slice(0, 12);
  const others = elsewhere(c, i, abroad);

  const ld = {
    '@context': 'https://schema.org',
    '@graph': [
      {
        '@type': 'WebPage',
        '@id': abs,
        url: abs,
        name: t.heading,
        description: desc,
        inLanguage: t.lang,
        isPartOf: { '@type': 'WebSite', name: 'PrivacyCard', url: SITE + '/' },
        primaryImageOfPage: { '@id': absImg }
      },
      {
        '@type': 'ImageObject',
        '@id': absImg,
        contentUrl: absImg,
        url: absImg,
        name: t.heading,
        caption: t.alt,
        width: c.width,
        height: c.height,
        encodingFormat: 'image/png',
        creator: { '@type': 'Person', name: 'Roland Meertens', url: 'https://meertens.dev' }
      },
      {
        '@type': 'BreadcrumbList',
        itemListElement: [
          { '@type': 'ListItem', position: 1, name: 'Loyalty card barcodes', item: SITE + '/' },
          { '@type': 'ListItem', position: 2, name: t.heading, item: abs }
        ]
      }
    ]
  };

  return `<!doctype html>
<html lang="${t.lang}">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>${esc(t.title)}</title>
  <meta name="description" content="${esc(desc)}" />
  <link rel="canonical" href="${abs}" />
  <meta name="robots" content="max-image-preview:large" />
  <meta property="og:site_name" content="PrivacyCard" />
  <meta property="og:title" content="${esc(t.heading)}" />
  <meta property="og:description" content="${esc(desc)}" />
  <meta property="og:url" content="${abs}" />
  <meta property="og:type" content="website" />
  <meta property="og:image" content="${absImg}" />
  <meta property="og:image:width" content="${c.width}" />
  <meta property="og:image:height" content="${c.height}" />
  <meta property="og:image:alt" content="${esc(t.alt)}" />
  <meta name="twitter:card" content="summary_large_image" />
  <link rel="preload" as="image" href="${c.image}" />
${HEAD_COMMON}
  ${jsonLd(ld)}
</head>
<body>
  <div class="container">
    <header class="site-header">
      <a class="logo" href="/" aria-label="PrivacyCard home">
        <svg viewBox="0 0 26 18" aria-hidden="true"><path d="M0 0h2v18H0zm4 0h1v18H4zm3 0h3v18H7zm5 0h1v18h-1zm3 0h2v18h-2zm4 0h1v18h-1zm3 0h1v18h-1zm2 0h2v18h-2z" fill="currentColor"/></svg>
        <span>PrivacyCard</span>
      </a>
      <nav class="site-nav">
        <a href="/">Cards</a>
        <a href="/blog/">Blog</a>
        <a href="/about.html">About</a>
      </nav>
    </header>

    <a class="back-link" href="/">${t.ui.back}</a>

    <main id="card" class="card-panel" data-id="${esc(s.id)}" data-code="${esc(s.code)}">
      <div class="card-head">
        <h1>${esc(t.label)}</h1>
        <p class="lead">${t.word} · ${esc(t.place.replace(/^the /, ''))}</p>
      </div>
      <div class="scan-card${PC.isLight(s.color) ? ' light' : ''}" style="--brand:${esc(s.color)}">
        <div class="label"><span>${esc(s.program)}</span><span>${PC.countryCode(s)}</span></div>
        <div class="barcode-stage${qr ? ' qr' : ''}">
          <img id="barcode" src="${c.image}" width="${c.width}" height="${c.height}" alt="${esc(t.alt)}" />
        </div>
      </div>
      <div class="actions">
        <button class="btn primary" id="fullscreen">${t.ui.fullscreen}</button>
        <button class="btn" id="copy">${t.ui.copy}</button>
        <button class="btn" id="favorite" aria-pressed="false">${t.ui.favorite}</button>
      </div>
      <dl class="card-notes">
        <dt>${t.ui.note}</dt><dd>${esc(t.note)}</dd>
        <dt>${t.ui.tip}</dt><dd>${t.ui.tipText}</dd>
        <dt>${t.ui.number}</dt><dd class="mono">${PC.groupDigits(esc(s.code))}</dd>
      </dl>

      <section class="card-more">
        <h2>${t.ui.how}</h2>
${t.paragraphs.map(p => `        <p>${p}</p>`).join('\n')}
        <p>${t.ui.why}</p>
${related.length ? `        <h2>${esc(t.ui.related)}</h2>
        <ul class="related">
${related.map(o => `          <li><a href="${o.url}">${esc(fullName(o.s))}</a></li>`).join('\n')}
          <li><a href="/">${t.ui.all(cards.length)}</a></li>
        </ul>
` : ''}${abroad.length ? `        <h2>${esc(t.ui.abroad)}</h2>
        <ul class="related">
${abroad.map(o => `          <li><a href="${o.url}">${esc(o.s.country)}</a></li>`).join('\n')}
        </ul>
` : ''}        <h2>${esc(t.ui.elsewhere)}</h2>
        <ul class="related">
${others.map(o => `          <li><a href="${o.url}">${esc(fullName(o.s))}, ${esc(o.s.country)}</a></li>`).join('\n')}
${related.length ? '' : `          <li><a href="/">${t.ui.all(cards.length)}</a></li>\n`}        </ul>
      </section>
    </main>

    <footer>
      <span>© <span id="year"></span> PrivacyCard · <a href="/about.html">About</a> · <a href="/sitemap.xml">Sitemap</a></span>
      <span>Made by <a href="https://meertens.dev">Roland Meertens</a></span>
    </footer>
  </div>

  <script src="/site.js"></script>
  <script src="/card.js"></script>
</body>
</html>
`;
}

cards.forEach((c, i) => {
  c.html = cardPage(c, i);
  write(`cards/${c.s.id}/index.html`, c.html);
});

// ─── Home page ────────────────────────────────────────────────────
// The whole list is static HTML: nothing to download or draw before it shows.
{
  const groups = new Map();
  for (const c of cards) {
    const k = PC.primaryCountry(c.s);
    if (!groups.has(k)) groups.set(k, []);
    groups.get(k).push(c);
  }
  let html = '';
  for (const [country, list] of groups) {
    html += `
      <section class="group">
        <div class="group-head">
          <h2>${esc(country)}</h2>
          <span>${list.length} ${list.length === 1 ? 'card' : 'cards'}</span>
        </div>
        <div class="grid">
${list.map(c => `          <div class="store-card-wrap" data-id="${esc(c.s.id)}" data-search="${esc(`${c.s.name} ${c.s.program} ${c.s.country}`.toLowerCase())}"><a class="store-card${PC.isLight(c.s.color) ? ' light' : ''}" href="${c.url}" style="--brand:${esc(c.s.color)}" title="${esc(c.title)}"><div class="top"><div><div class="store-name">${esc(c.s.name)}</div><div class="store-program">${esc(c.s.program)}</div></div><span class="cc" title="${esc(c.s.country)}">${PC.countryCode(c.s)}</span></div><div class="strip${isQR(c.s) ? ' qr' : ''}">${tileSvg(c.s)}<span class="num">${PC.groupDigits(esc(c.s.code))}</span></div></a><button type="button" class="favorite-toggle" aria-pressed="false" aria-label="Favorite ${esc(c.s.name)}" title="Favorite this card">☆</button></div>`).join('\n')}
        </div>
      </section>`;
  }

  const ld = {
    '@context': 'https://schema.org',
    '@graph': [
      {
        '@type': 'WebSite',
        name: 'PrivacyCard',
        url: SITE + '/',
        description: 'Shared loyalty card barcodes you can scan without registering.',
        author: { '@type': 'Person', name: 'Roland Meertens', url: 'https://meertens.dev' }
      },
      {
        '@type': 'ItemList',
        name: 'Loyalty card barcodes',
        numberOfItems: cards.length,
        itemListElement: cards.map((c, i) => ({ '@type': 'ListItem', position: i + 1, name: c.title, url: SITE + c.url }))
      }
    ]
  };

  const file = path.join(ROOT, 'index.html');
  let page = fs.readFileSync(file, 'utf8');
  const swap = (name, content) => {
    const re = new RegExp(`(<!-- ${name}:start -->)[\\s\\S]*?(<!-- ${name}:end -->)`);
    if (!re.test(page)) throw new Error(`index.html is missing the ${name} markers`);
    page = page.replace(re, (_, a, b) => `${a}${content}${b}`);
  };
  swap('cards', html + '\n    ');
  swap('jsonld', jsonLd(ld));
  fs.writeFileSync(file, page);
}

// ─── Sitemap ──────────────────────────────────────────────────────
// The blog is written by hand: blog/index.html plus one blog/<slug>/index.html per post.
// A page's date only moves when its content does, so search engines can trust it. Rebuilding
// an unchanged site leaves lastmod.json, and so the sitemap, as it was.
const LASTMOD = path.join(TOOLS, 'lastmod.json');
const before = fs.existsSync(LASTMOD) ? JSON.parse(fs.readFileSync(LASTMOD, 'utf8')) : {};
const dates = {};
function entry(url, html, extra = '') {
  const hash = createHash('sha256').update(html).digest('hex').slice(0, 16);
  dates[url] = before[url]?.hash === hash ? before[url] : { hash, date: new Date().toISOString().slice(0, 10) };
  return `  <url><loc>${SITE}${url}</loc><lastmod>${dates[url].date}</lastmod>${extra}</url>`;
}
const read = rel => fs.readFileSync(path.join(ROOT, rel), 'utf8');

const blogPages = ['/blog/', ...fs.readdirSync(path.join(ROOT, 'blog'))
  .filter(d => fs.existsSync(path.join(ROOT, 'blog', d, 'index.html')))
  .sort()
  .map(d => `/blog/${d}/`)];

write('sitemap.xml', `<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9" xmlns:image="http://www.google.com/schemas/sitemap-image/1.1">
${entry('/', read('index.html'))}
${entry('/about.html', read('about.html'))}
${entry('/privacy.html', read('privacy.html'))}
${blogPages.map(p => entry(p, read(`${p.slice(1)}index.html`))).join('\n')}
${cards.map(c => entry(c.url, c.html, `<image:image><image:loc>${SITE}${c.image}</image:loc></image:image>`)).join('\n')}
</urlset>
`);
fs.writeFileSync(LASTMOD, JSON.stringify(dates, null, 1) + '\n');

// ─── Card feed ────────────────────────────────────────────────────
// Installed apps read this, so within v1 only add fields: never rename, remove or retype one.
// No timestamp: the file, and so its ETag, must only change when a card does.
{
  const text = ['id', 'name', 'program', 'country', 'emoji', 'color', 'code', 'format', 'note'];
  const feed = STORES.map(s => {
    const card = Object.fromEntries(text.map(k => [k, k === 'format' ? (s.format || 'CODE128').toUpperCase() : s[k] ?? '']));
    for (const k of text) if (typeof card[k] !== 'string') throw new Error(`${s.id}: ${k} must be text`);
    for (const k of ['id', 'name', 'country', 'code']) if (!card[k]) throw new Error(`${s.id || s.name}: ${k} is missing`);
    if (!/^#[0-9a-f]{6}$/i.test(card.color)) throw new Error(`${s.id}: color must look like #1a2b3c`);
    return card;
  });
  if (new Set(feed.map(c => c.id)).size !== feed.length) throw new Error('Card ids must be unique');
  write('api/v1/cards.json', `{"version":1,"cards":[\n${feed.map(c => JSON.stringify(c)).join(',\n')}\n]}\n`);
}

console.log(`Built ${cards.length} card pages and images.`);
