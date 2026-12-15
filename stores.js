// Loyalty card data. Each entry maps to a barcode and metadata.
window.STORES = [
  // ─── United Kingdom ───────────────────────────────────────────────
  {
    id: "tesco",
    name: "Tesco",
    program: "Clubcard",
    country: "United Kingdom",
    emoji: "🇬🇧",
    color: "#EE1C2E",
    code: "634000020724155902",
    format: "CODE128",
    note: "Clubcard Prices at checkout."
  },
  {
    id: "sainsburys",
    name: "Sainsbury's",
    program: "Nectar",
    country: "United Kingdom",
    emoji: "🇬🇧",
    color: "#F06C00",
    code: "9826300079614571032",
    format: "CODE128",
    note: "Nectar prices apply at the till."
  },

  {
    id: "boots",
    name: "Boots",
    program: "Advantage Card",
    country: "United Kingdom",
    emoji: "🇬🇧",
    color: "#05054B",
    code: "6330357000162650910",
    format: "CODE128",
    note: "4 points per £1 spent."
  },

  {
    id: "coop",
    name: "Co-op",
    program: "Membership",
    country: "United Kingdom",
    emoji: "🇬🇧",
    color: "#00B1E7",
    code: "633174913710764145",
    format: "QR",
    note: "Scan the QR code at the till to earn Co-op Membership rewards."
  },
  {
    id: "lidl",
    name: "Lidl",
    program: "Lidl Plus",
    country: "United Kingdom",
    emoji: "🇬🇧",
    color: "#0050AA",
    code: "774400099349337560",
    format: "QR",
    note: "Scan the QR code at the till for Lidl Plus prices."
  },
  {
    id: "waitrose",
    name: "Waitrose",
    program: "myWaitrose",
    country: "United Kingdom",
    emoji: "🇬🇧",
    color: "#224534",
    code: "9210315518079511",
    format: "CODE128",
    note: "Scan at the till for myWaitrose offers."
  },
  {
    id: "ikea",
    name: "IKEA",
    program: "IKEA Family",
    country: "United Kingdom",
    emoji: "🇬🇧",
    color: "#0058A3",
    code: "6275980194671974316",
    format: "QR",
    note: "Scan the QR code at the till for IKEA Family prices and free hot drinks."
  },
  {
    id: "morrisons",
    name: "Morrisons",
    program: "More Card",
    country: "United Kingdom",
    emoji: "🇬🇧",
    color: "#007B3D",
    code: "9826135902917828638",
    format: "CODE128",
    note: "Scan at the till for More Card Prices."
  },
  {
    id: "holland-and-barrett",
    name: "Holland & Barrett",
    program: "Rewards for Life",
    country: "United Kingdom",
    emoji: "🇬🇧",
    color: "#004F36",
    code: "2916057889889",
    format: "QR",
    note: "Scan the QR code at the till for Rewards for Life member prices."
  },
  {
    id: "asda",
    name: "Asda",
    program: "Asda Rewards",
    country: "United Kingdom",
    emoji: "🇬🇧",
    color: "#78BE20",
    code: "9939000683425422",
    format: "CODE128",
    note: "Scan at checkout for Asda Rewards."
  },
  {
    id: "iceland",
    name: "Iceland",
    program: "Bonus Card",
    country: "United Kingdom",
    emoji: "🇬🇧",
    color: "#E2001A",
    code: "633204003067855240700073",
    format: "CODE128",
    note: "Scan at the till for Iceland Bonus Card offers."
  },
  {
    id: "spar",
    name: "SPAR",
    program: "SPAR Rewards",
    country: "United Kingdom",
    emoji: "🇬🇧",
    color: "#00843D",
    code: "7261000082578",
    format: "CODE128",
    note: "Scan at checkout for SPAR Rewards prices."
  },
  {
    id: "east-of-england-coop",
    name: "East of England Co-op",
    program: "Membership",
    country: "United Kingdom",
    emoji: "🇬🇧",
    color: "#005DAA",
    code: "15106926042",
    format: "CODE128",
    note: "For East of England Co-op stores (separate from the national Co-op Group)."
  },
  {
    id: "midcounties-coop",
    name: "Midcounties Co-op",
    program: "Your Co-op Membership",
    country: "United Kingdom",
    emoji: "🇬🇧",
    color: "#0076A8",
    code: "633174950214486239",
    format: "CODE128",
    note: "For Midcounties Co-op stores (separate from the national Co-op Group)."
  },
  {
    id: "southern-coop",
    name: "Southern Co-op",
    program: "Membership",
    country: "United Kingdom",
    emoji: "🇬🇧",
    color: "#006B54",
    code: "704202500000874535",
    format: "CODE128",
    note: "For Southern Co-op stores (separate from the national Co-op Group)."
  },
  {
    id: "superdrug",
    name: "Superdrug",
    program: "Health & Beautycard",
    country: "United Kingdom",
    emoji: "🇬🇧",
    color: "#E6007E",
    code: "2661668279412",
    format: "CODE128",
    note: "Scan at the till for Health & Beautycard member prices."
  },
  {
    id: "john-lewis",
    name: "John Lewis",
    program: "My John Lewis",
    country: "United Kingdom",
    emoji: "🇬🇧",
    color: "#1A1A1A",
    code: "8018505410660615322978",
    format: "CODE128",
    note: "Scan at checkout for My John Lewis member offers."
  },
  {
    id: "greggs",
    name: "Greggs",
    program: "Greggs App",
    country: "United Kingdom",
    emoji: "🇬🇧",
    color: "#00558F",
    code: "d711f8e3-1b19-4e15-91fa-de104b470fd8",
    format: "QR",
    note: "Scan the QR code at the till for Greggs App."
  },
  {
    id: "starbucks",
    name: "Starbucks",
    program: "Starbucks Rewards",
    country: "United Kingdom",
    emoji: "🇬🇧",
    color: "#00704A",
    code: "*$|001|01468e07-cde5-4fae-96a4-c0ec34bd1bcb",
    format: "QR",
    note: "Scan the QR code at the till for Starbucks Rewards."
  },
  {
    id: "bp",
    name: "BP",
    program: "BPme Rewards",
    country: "United Kingdom",
    emoji: "🇬🇧",
    color: "#007A33",
    code: "705676600030062842",
    format: "CODE128",
    note: "Scan at the till for BPme Rewards."
  },
  {
    id: "shell",
    name: "Shell",
    program: "Shell GO+ Rewards",
    country: "United Kingdom",
    emoji: "🇬🇧",
    color: "#DD1D21",
    code: "2917505559521",
    format: "CODE128",
    note: "Scan at the till for Shell GO+ Rewards."
  },

  // ─── Netherlands ──────────────────────────────────────────────────
  {
    id: "albert-heijn",
    name: "Albert Heijn",
    program: "Bonuskaart",
    country: "Netherlands",
    emoji: "🇳🇱",
    color: "#0072CE",
    code: "2623068685576",
    format: "CODE128",
    note: "Scan at checkout for Bonus discounts. No registration required."
  },
  {
    id: "jumbo",
    name: "Jumbo",
    program: "Extra's Spaarprogramma",
    country: "Netherlands",
    emoji: "🇳🇱",
    color: "#FCD200",
    code: "2622354259057",
    format: "CODE128",
    note: "Use at the till for promo discounts."
  },
  {
    id: "kruidvat",
    name: "Kruidvat",
    program: "Voordeelkaart",
    country: "Netherlands / Belgium",
    emoji: "🇳🇱",
    color: "#005CA9",
    code: "2621922639734",
    format: "CODE128",
    note: "Earn vouchers via the points system."
  },
  {
    id: "etos",
    name: "Etos",
    program: "Mijn Etos",
    country: "Netherlands",
    emoji: "🇳🇱",
    color: "#9CC9B2",
    code: "2621382112914",
    format: "CODE128",
    note: "Scan at checkout for Mijn Etos discounts."
  },
  {
    id: "gamma",
    name: "Gamma",
    program: "Voordeelpas",
    country: "Netherlands",
    emoji: "🇳🇱",
    color: "#004684",
    code: "2582000000344",
    format: "CODE128",
    note: "Scan at checkout for Gamma Voordeelpas discounts."
  }
];
