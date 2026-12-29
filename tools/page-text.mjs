// Words on the card pages: titles, descriptions and the text below the code.
// stores.js stays the source for the card itself (the apps read that); this file only
// holds what search visitors see. Pages listed in NL are written in Dutch.

// What people call the card when they search, where that differs from "<shop> <programme>".
const LABELS = {
  sainsburys: "Sainsbury's Nectar card",
  'lidl-ie': 'Lidl Plus Ireland card',
  coop: 'Co-op membership card',
  'southern-coop': 'Southern Co-op membership card',
  'east-of-england-coop': 'East of England Co-op membership card',
  'midcounties-coop': 'Midcounties Co-op membership card',
  adidas: 'adidas member card (adiClub)',
  cex: 'CeX membership card',
  nandos: 'Nando’s Card (loyalty card)',
  'pets-at-home': 'Pets at Home Pets Club card',
  waitrose: 'myWaitrose card',
  'john-lewis': 'My John Lewis card',
  'marks-and-spencer': 'M&S Sparks card',
  'b-and-q': 'B&Q Club card',
  greggs: 'Greggs loyalty card',
  bp: 'BPme Rewards card'
};
const PROGRAM_LABELS = {
  'IKEA Family': 'IKEA Family card',
  'Lidl Plus': 'Lidl Plus card',
  'Decathlon Membership': 'Decathlon membership card',
  'UNIQLO Membership': 'UNIQLO membership card',
  myMediaMarkt: 'MediaMarkt card (myMediaMarkt)'
};

// Extra paragraph (HTML) for pages people already find, or search for most.
const EXTRA = {
  tesco: 'Clubcard Prices are the lower prices shown next to the normal price on the shelf. They come off the total once a Clubcard is scanned.',
  sainsburys: 'Nectar Prices are the lower prices shown next to the normal price on the shelf. They come off the total once a Nectar card is scanned.',
  boots: 'Looking for your own Advantage Card number? It is not on this page: the number here belongs to a shared card. Check the Boots app or your Boots account instead.',
  coop: 'This card is for the national Co-op Group. Some Co-op shops belong to separate societies with their own membership: <a href="/cards/southern-coop/">Southern Co-op</a>, <a href="/cards/midcounties-coop/">Midcounties Co-op</a> and <a href="/cards/east-of-england-coop/">East of England Co-op</a>.',
  'southern-coop': 'Southern Co-op is a separate society with its own membership card. In a shop of the national Co-op Group, use the <a href="/cards/coop/">Co-op membership card</a> instead. Your receipt says which of the two runs the shop.',
  lidl: 'Lidl normally shows this QR code in the Lidl Plus app, which needs an account. Coupons that have to be activated in the app depend on the shared account, so do not count on those.',
  morrisons: 'More Card Prices are the lower prices shown next to the normal price on the shelf. They come off the total once a More Card is scanned.',
  waitrose: 'Personal vouchers belong to the account behind a card. If you want vouchers chosen for you, you need your own myWaitrose account.',
  adidas: 'adiClub is the name of the adidas membership programme, so this is the code to show when a shop asks for your adidas member card. Personal offers and your own order history need your own adidas membership.',
  nandos: 'A Nando’s Card collects Chillies, which turn into rewards. Chillies you collect with this QR code go to the shared card. To save up for your own reward, you need your own card.',
  'pets-at-home': 'Pets Club is the Pets at Home membership scheme. Anything tied to your own pet, such as reminders or personal vouchers, needs your own Pets Club account.',
  cex: 'Use this membership card when you buy something. To sell or trade in at CeX you need your own membership, because the sale has to be in your name.'
};

// Dutch pages. label: what people search for; note: the Dutch version of the note in stores.js.
const NL = {
  'albert-heijn': { label: 'Albert Heijn Bonuskaart', note: 'Scan bij de kassa voor de Bonusaanbiedingen.', extra: 'De Bonusaanbiedingen gaan van je totaal af zodra er een Bonuskaart is gescand. Persoonlijke aanbiedingen horen bij het account achter een kaart. Wil je die gebruiken, dan heb je een eigen Bonuskaart nodig.' },
  jumbo: { label: 'Jumbo Extra’s klantenkaart', note: 'Gebruik bij de kassa voor de aanbiedingen van Jumbo Extra’s.', extra: 'Punten die je met deze kaart spaart, komen op de gedeelde kaart. Wil je zelf sparen, dan heb je een eigen Jumbo Extra’s-account nodig.' },
  kruidvat: { label: 'Kruidvat Voordeelkaart', note: 'Spaar punten voor waardebonnen.', extra: 'Deze gedeelde kaart hoef je niet te activeren of te registreren. Heb je zelf een Voordeelkaart die je wilt activeren, dan doe je dat bij Kruidvat, niet hier.' },
  'kruidvat-nl': { label: 'Kruidvat Club kaart', note: 'Scan de barcode bij de kassa om Kruidvat Club-punten te sparen en ledenvoordeel te krijgen.' },
  etos: { label: 'Mijn Etos klantenkaart', note: 'Scan bij de kassa voor de kortingen van Mijn Etos.' },
  gamma: { label: 'GAMMA Voordeelpas (klantenkaart)', note: 'Scan bij de kassa voor de kortingen van de GAMMA Voordeelpas.', extra: 'Deze gedeelde GAMMA-kaart hoef je niet te registreren. Voor GAMMA in België is er de <a href="/cards/gamma-be/">GAMMAplus-kaart</a>.' },
  'gamma-be': { label: 'GAMMAplus kaart', note: 'Scan bij de kassa voor de kortingen van GAMMAplus in België.', extra: 'Deze gedeelde GAMMAplus-kaart hoef je niet te registreren. Voor GAMMA in Nederland is er de <a href="/cards/gamma/">GAMMA Voordeelpas</a>.' },
  praxis: { label: 'Praxis Plus klantenkaart', note: 'Scan bij de kassa voor de kortingen van Praxis Plus.' },
  karwei: { label: 'Club Karwei klantenkaart', note: 'Scan bij de kassa voor de kortingen van Club Karwei.' },
  decathlon: { label: 'Decathlon klantenkaart', note: 'Scan bij de kassa voor de voordelen van het Decathlon-lidmaatschap.' },
  'gall-and-gall': { label: 'Mijn Gall & Gall klantenkaart', note: 'Scan bij de kassa voor de kortingen en punten van Mijn Gall & Gall.' },
  'ici-paris-xl': { label: 'ICI PARIS XL klantenkaart', note: 'Scan bij de kassa voor ledenkorting en punten.' },
  dekamarkt: { label: 'DekaMarkt klantenkaart', note: 'Scan bij de kassa om punten van Goed voor elkaar te sparen en ledenaanbiedingen te gebruiken.' },
  welkoop: { label: 'Welkoop klantenpas', note: 'Scan bij de kassa om Welkoop-punten te sparen.' },
  'xenos-nl': { label: 'Xtra Xenos klantenkaart', note: 'Scan de QR-code bij de kassa voor de ledenaanbiedingen van Xtra Xenos.' },
  'air-miles': { label: 'Air Miles kaart', note: 'Scan bij winkels die meedoen aan Air Miles om Air Miles te sparen.' },
  primera: { label: 'PrimeraPas', note: 'Scan bij de kassa om punten op de PrimeraPas te sparen en ledenaanbiedingen te gebruiken.' },
  daka: { label: 'DAKA klantenkaart', note: 'Scan bij de kassa om 4% winkeltegoed te sparen en ledencoupons te gebruiken.' },
  'toolstation-nl': { label: 'Toolstation PRO-kaart', note: 'Scan bij de kassa om met de PRO-kaart te sparen en ledenaanbiedingen te krijgen.' },
  hubo: { label: 'Hubo Club klantenkaart', note: 'Scan bij de kassa om Hubo Club-punten te sparen en ledenaanbiedingen te gebruiken.' },
  groenrijk: { label: 'GroenRijk klantenkaart', note: 'Scan bij de kassa voor de voordelen en aanbiedingen van de klantenkaart.' },
  intratuin: { label: 'Intratuin Extra klantenkaart', note: 'Scan bij de kassa om punten van Intratuin Extra te sparen en ledenvouchers te gebruiken.' },
  hema: { label: 'HEMA pas', note: 'Scan bij de kassa om HEMA-punten te sparen en ledencoupons te gebruiken.' },
  scapino: { label: 'Scapino klantenkaart (Extra’s)', note: 'Scan bij de kassa om met Scapino Extra’s te sparen en ledenvoordeel te krijgen.' },
  vanharen: { label: 'vanHaren PLUS klantenkaart', note: 'Scan de vanHaren PLUS-klantenkaart in de winkel voor ledenprijzen en ledenvoordeel.' },
  hornbach: { label: 'Hornbach klantenkaart', note: 'Scan in de winkel om de Hornbach-klantenkaart en digitale kassabonnen te gebruiken.', extra: 'De digitale kassabon komt in het gedeelde account terecht, niet bij jou. Bewaar dus de papieren bon als je iets wilt ruilen.' },
  'lidl-nl': { label: 'Lidl Plus kaart', note: 'Scan bij de kassa voor Lidl Plus-prijzen, coupons en beloningen.' },
  'holland-and-barrett-nl': { label: 'Holland & Barrett klantenkaart', note: 'Scan bij de kassa om H&B-punten te sparen en ledenkorting te gebruiken.' },
  'plus-nl': { label: 'PLUS klantenkaart (PLUSpunten)', note: 'Scan de QR-code bij de kassa om PLUSpunten en digitale zegels te sparen.' },
  'vomar-nl': { label: 'Vomar Klant-is-Koning kaart', note: 'Scan de barcode bij de kassa om het Klant-is-Koning-lidmaatschap te gebruiken.' },
  'intersport-nl': { label: 'INTERSPORT CLUB klantenkaart', note: 'Scan de barcode bij de kassa om tegoed van INTERSPORT CLUB te sparen.' },
  'canda-nl': { label: 'C&A for you klantenkaart', note: 'Laat deze barcode zien bij de kassa van C&A in Nederland.' },
  'uniqlo-nl': { label: 'UNIQLO klantenkaart', note: 'Scan de barcode bij de kassa om je aankoop aan het UNIQLO-lidmaatschap te koppelen.' },
  'mediamarkt-nl': { label: 'MediaMarkt klantenkaart', note: 'Scan de QR-code bij de kassa om punten van myMediaMarkt te sparen.' },
  hoogvliet: { label: 'Hoogvliet klantenkaart', note: 'Scan bij de kassa voor de voordelen en aanbiedingen van de klantenkaart.' },
  'hunkemoller-nl': { label: 'Hunkemöller membercard', note: 'Scan de membercard in de winkel om Passion Points te sparen en ledenvoordeel te krijgen.' },
  'ikea-nl': { label: 'IKEA Family kaart', note: 'Scan de QR-code bij de kassa voor IKEA Family-prijzen en gratis warme dranken.' }
};

const NL_PLACES = { Netherlands: 'Nederland', Belgium: 'België' };
const MAX_TITLE = 60;

// What a scan gives, read from the note in stores.js, so a page never promises more than that.
const givesDiscount = note => /price|discount|offer|deal|coupon|voucher|promo/i.test(note);
const givesPoints = note => /point|stamp|beans|stars|chillies|credit|savings|balance|collect|earn|voucher/i.test(note);

// First ending that fits in what Google shows of a title.
const fit = (base, endings) => base + (endings.find(e => (base + e).length <= MAX_TITLE) ?? '');

const joinWith = (word, list) => (list.length < 2 ? list.join('') : `${list.slice(0, -1).join(', ')} ${word} ${list.at(-1)}`);

export function pageText(s, { fullName, placeName, isQR, repeated, esc }) {
  const places = s.country.split('/').map(c => c.trim());
  const discount = givesDiscount(s.note);
  const points = givesPoints(s.note);
  const nl = NL[s.id];

  if (nl) {
    const word = isQR ? 'QR-code' : 'barcode';
    const where = joinWith('en', places.map(p => NL_PLACES[p]));
    if (places.some(p => !NL_PLACES[p])) throw new Error(`${s.id}: no Dutch name for ${s.country}`);
    const heading = `${nl.label} ${word}`;
    return {
      lang: 'nl',
      word,
      label: nl.label,
      heading,
      title: fit(heading, [' – scannen zonder aanmelden', ' zonder aanmelden', '']),
      description: `Gratis ${nl.label} als ${word} voor ${where}. ` +
        (discount ? 'Laat hem scannen bij de kassa voor de aanbiedingen.' : 'Laat hem scannen bij de kassa.') +
        ' Geen account, app of e-mailadres nodig.',
      alt: `${heading} om te scannen bij de kassa in ${where}`,
      place: where,
      note: nl.note,
      paragraphs: [
        `Dit is een gedeelde ${esc(nl.label)} voor ${esc(where)}. Open deze pagina bij de kassa, tik op <em>Schermvullend</em> en houd je telefoon onder de scanner. Je hebt geen account of app nodig en hoeft je e-mailadres niet te geven.`,
        nl.extra,
        points && !/Punten die je/.test(nl.extra || '') && 'Wat je met deze kaart spaart, komt op de gedeelde kaart en niet bij jou. Wil je zelf sparen, dan heb je een eigen kaart nodig.',
        `Een gedeelde kaart kan ophouden met werken. Lukt het scannen niet, zet dan je scherm lichter of ${isQR ? 'houd je telefoon iets verder van de scanner' : 'draai je telefoon een kwartslag, zodat de streepjes breder worden'}.`
      ].filter(Boolean),
      ui: {
        back: '← alle kaarten', note: 'Uitleg', tip: 'Tip', number: 'Nummer',
        tipText: `Zet je scherm op de hoogste helderheid, dan leest de scanner de ${word} sneller.`,
        fullscreen: 'Schermvullend', copy: 'Nummer kopiëren', favorite: '☆ Favoriet',
        how: `Zo gebruik je deze ${word}`,
        related: `Meer klantenkaarten in ${NL_PLACES[places[0]]}`,
        all: n => `Alle ${n} kaarten`,
        abroad: `${s.name} in andere landen`,
        why: 'Waarom geen eigen account? Lees <a href="/blog/what-happens-when-your-data-is-stolen/" hreflang="en">wat er gebeurt als je gegevens worden gestolen</a> en <a href="/blog/what-your-loyalty-card-knows-about-you/" hreflang="en">wat je klantenkaart over je bijhoudt</a> (in het Engels).',
        elsewhere: 'Klantenkaarten in andere landen'
      }
    };
  }

  const word = isQR ? 'QR code' : 'barcode';
  const where = placeName;
  const label = LABELS[s.id] || PROGRAM_LABELS[s.program] || fullName;
  const short = { 'United Kingdom': 'UK', 'United States': 'US' };
  const country = places.map(p => short[p] || p).join(' and ');
  const heading = `${label} ${word}`;
  // Country in the title when several countries have the same card.
  const base = repeated ? `${heading}, ${country}` : heading;
  return {
    lang: 'en',
    word,
    label,
    heading,
    title: fit(base, [' – scan without signing up', ' – no sign-up needed', ' – no sign-up', '']),
    description: `Free ${label} ${word} for ${where}. ` +
      (discount ? 'Scan it at the till to get the member offers.' : 'Scan it at the till.') +
      ' No account, app or email address needed.',
    alt: `${heading} to scan at the till in ${where}`,
    place: where,
    note: s.note,
    paragraphs: [
      `This is a shared ${esc(label)} for ${esc(where)}. Open this page at the checkout, tap <em>Show full screen</em> and hold your phone under the scanner. You don’t need an account or an app, and you don’t give your email address.`,
      EXTRA[s.id],
      points && s.id !== 'nandos' && 'Anything you collect with this card goes to the shared card, not to you. To save up for yourself, you need your own card.',
      `A shared card can stop working. If the scan fails, make your screen brighter or ${isQR ? 'hold your phone a little further from the scanner' : 'turn your phone sideways so the bars get wider'}.`
    ].filter(Boolean),
    ui: {
      back: '← all cards', note: 'Note', tip: 'Tip', number: 'Number',
      tipText: `Turn your screen brightness up so the scanner reads the ${word} first time.`,
      fullscreen: 'Show full screen', copy: 'Copy number', favorite: '☆ Favorite',
      how: `How to use this ${word}`,
      related: `More loyalty cards in ${/^(Netherlands|United )/.test(places[0]) ? 'the ' : ''}${places[0]}`,
      all: n => `All ${n} cards`,
      abroad: `${s.name} in other countries`,
      why: 'Why not sign up yourself? Read <a href="/blog/what-happens-when-your-data-is-stolen/">what happens when your data is stolen</a> and <a href="/blog/what-your-loyalty-card-knows-about-you/">what your loyalty card records about you</a>.',
      elsewhere: 'Loyalty cards in other countries'
    }
  };
}

export const dutchIds = Object.keys(NL);
export const customIds = [...Object.keys(LABELS), ...Object.keys(EXTRA), ...dutchIds];
