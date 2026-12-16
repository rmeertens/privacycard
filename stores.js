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
  {
    id: "marks-and-spencer",
    name: "M&S",
    program: "Sparks",
    country: "United Kingdom",
    emoji: "🇬🇧",
    color: "#1A1A1A",
    code: "982601331165745325",
    format: "CODE128",
    note: "Scan at the till for M&S Sparks."
  },
  {
    id: "b-and-q",
    name: "B&Q",
    program: "B&Q Club",
    country: "United Kingdom",
    emoji: "🇬🇧",
    color: "#F36F21",
    code: "6356669357327825",
    format: "CODE128",
    note: "Scan at checkout for B&Q Club member discounts."
  },
  {
    id: "pets-at-home",
    name: "Pets at Home",
    program: "Pets Club",
    country: "United Kingdom",
    emoji: "🇬🇧",
    color: "#00833E",
    code: "6300068421136533",
    format: "CODE128",
    note: "Scan at checkout for Pets Club member offers."
  },

  {
    id: "decathlon-uk",
    name: "Decathlon",
    program: "Decathlon Membership",
    country: "United Kingdom",
    emoji: "🇬🇧",
    color: "#3643BA",
    code: "2094818260655",
    format: "CODE128",
    note: "Scan at checkout for Decathlon Membership benefits."
  },
  {
    id: "hobbycraft",
    name: "Hobbycraft",
    program: "Hobbycraft Club",
    country: "United Kingdom",
    emoji: "🇬🇧",
    color: "#E5007E",
    code: "621000071381312",
    format: "CODE128",
    note: "Scan at checkout to collect Club points and member offers."
  },
  {
    id: "petplace",
    name: "Petplace",
    program: "Petplace loyalty card",
    country: "United Kingdom",
    emoji: "🇬🇧",
    color: "#F39200",
    code: "40016115",
    format: "CODE128",
    note: "Scan at checkout to collect loyalty points and member offers."
  },
  {
    id: "costa",
    name: "Costa Coffee",
    program: "Costa Club",
    country: "United Kingdom",
    emoji: "🇬🇧",
    color: "#A31E22",
    code: "9980001899107000329896",
    format: "QR",
    note: "Scan at the till to collect beans and redeem Costa Club rewards."
  },
  {
    id: "waterstones",
    name: "Waterstones",
    program: "Waterstones Plus",
    country: "United Kingdom",
    emoji: "🇬🇧",
    color: "#7AB929",
    code: "9826157710500227",
    format: "QR",
    note: "Scan at checkout to collect Plus stamps and earn credit."
  },
  {
    id: "nandos",
    name: "Nando’s",
    program: "Nando’s Card",
    country: "United Kingdom",
    emoji: "🇬🇧",
    color: "#E4002B",
    code: "18329830653385",
    format: "QR",
    note: "Scan at checkout to collect Chillies and redeem Nando’s rewards."
  },
  {
    id: "screwfix",
    name: "Screwfix",
    program: "Screwfix Card",
    country: "United Kingdom",
    emoji: "🇬🇧",
    color: "#005DAA",
    code: "{\"uid\":\"03AECC76-DED6-4687-AFDB-74C3BB19D3C6\",\"os\":\"i\"}",
    format: "QR",
    note: "Show this QR at the till to load a Screwfix account."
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
  },
  {
    id: "praxis",
    name: "Praxis",
    program: "Praxis Plus",
    country: "Netherlands",
    emoji: "🇳🇱",
    color: "#FFD500",
    code: "2742105072770",
    format: "CODE128",
    note: "Scan at checkout for Praxis Plus discounts."
  },
  {
    id: "karwei",
    name: "Karwei",
    program: "Club Karwei",
    country: "Netherlands",
    emoji: "🇳🇱",
    color: "#1A1A1A",
    code: "2619105093305",
    format: "CODE128",
    note: "Scan at checkout for Club Karwei discounts."
  },
  {
    id: "decathlon",
    name: "Decathlon",
    program: "Decathlon Membership",
    country: "Netherlands",
    emoji: "🇳🇱",
    color: "#3643BA",
    code: "2094818260655",
    format: "CODE128",
    note: "Scan at checkout for Decathlon Membership benefits."
  },
  {
    id: "gall-and-gall",
    name: "Gall & Gall",
    program: "Mijn Gall & Gall",
    country: "Netherlands",
    emoji: "🇳🇱",
    color: "#D71920",
    code: "2622509069975",
    format: "CODE128",
    note: "Scan at checkout for Mijn Gall & Gall discounts and points."
  },
  {
    id: "ici-paris-xl",
    name: "ICI PARIS XL",
    program: "ICI Member Card",
    country: "Netherlands",
    emoji: "🇳🇱",
    color: "#7B2D83",
    code: "2620420596976",
    format: "CODE128",
    note: "Scan at checkout for ICI Member discounts and points."
  },
  {
    id: "dekamarkt",
    name: "DekaMarkt",
    program: "Goed voor elkaar",
    country: "Netherlands",
    emoji: "🇳🇱",
    color: "#007A3D",
    code: "2601539880255",
    format: "CODE128",
    note: "Scan at checkout to collect Goed voor elkaar points and use member offers."
  },
  {
    id: "welkoop",
    name: "Welkoop",
    program: "Welkoop klantenpas",
    country: "Netherlands",
    emoji: "🇳🇱",
    color: "#007A53",
    code: "2800000000445553",
    format: "CODE128",
    note: "Scan at checkout to collect Welkoop points and use personal vouchers."
  },
  {
    id: "air-miles",
    name: "Air Miles",
    program: "Air Miles",
    country: "Netherlands",
    emoji: "🇳🇱",
    color: "#E6007E",
    code: "2604965160861",
    format: "CODE128",
    note: "Scan at participating Air Miles partners to collect Air Miles."
  },
  {
    id: "primera",
    name: "Primera",
    program: "PrimeraPas",
    country: "Netherlands",
    emoji: "🇳🇱",
    color: "#D00070",
    code: "2630025587224",
    format: "CODE128",
    note: "Scan at checkout to collect PrimeraPas points and use member offers."
  },
  {
    id: "daka",
    name: "DAKA",
    program: "DAKA Account",
    country: "Netherlands",
    emoji: "🇳🇱",
    color: "#E30613",
    code: "8134606",
    format: "CODE128",
    note: "Scan at checkout to collect 4% shop credit and use member coupons."
  },
  {
    id: "toolstation-nl",
    name: "Toolstation",
    program: "PRO-kaart",
    country: "Netherlands",
    emoji: "🇳🇱",
    color: "#005DAA",
    code: "CWW02997036",
    format: "QR",
    note: "Scan at checkout to collect PRO-kaart savings and member deals."
  },
  {
    id: "hubo",
    name: "Hubo",
    program: "Hubo Club",
    country: "Netherlands",
    emoji: "🇳🇱",
    color: "#FFD200",
    code: "2710000031116",
    format: "CODE128",
    note: "Scan at checkout to collect Hubo Club points and use member offers."
  },
  {
    id: "intratuin",
    name: "Intratuin",
    program: "Intratuin Extra",
    country: "Netherlands",
    emoji: "🇳🇱",
    color: "#009D4A",
    code: "95012345678903",
    format: "QR",
    note: "Scan at checkout to collect Intratuin Extra points and use member vouchers."
  },
  {
    id: "hema",
    name: "HEMA",
    program: "HEMA pas",
    country: "Netherlands",
    emoji: "🇳🇱",
    color: "#E30613",
    code: "CUSTOMER_V2|a40e41ba-94e6-4b38-b375-81e19cabe312|211362738|de|true|",
    format: "QR",
    note: "Scan at checkout to collect HEMA points and activate member coupons."
  },
  {
    id: "scapino",
    name: "Scapino",
    program: "Scapino Extra's",
    country: "Netherlands",
    emoji: "🇳🇱",
    color: "#E2001A",
    code: "7220240168",
    format: "QR",
    note: "Scan at checkout to collect Scapino Extra’s savings and member benefits."
  },
  {
    id: "hornbach",
    name: "Hornbach",
    program: "Hornbach klantenkaart",
    country: "Netherlands",
    emoji: "🇳🇱",
    color: "#FF6600",
    code: "9HB2010079264",
    format: "QR",
    note: "Scan in store to use your Hornbach customer card and digital receipts."
  },
  {
    id: "ikea-nl",
    name: "IKEA",
    program: "IKEA Family",
    country: "Netherlands",
    emoji: "🇳🇱",
    color: "#0058A3",
    code: "6275980153791805313",
    format: "QR",
    note: "Scan the QR code at the till for IKEA Family prices and free hot drinks."
  },

  // ─── Belgium ──────────────────────────────────────────────────────
  {
    id: "brico",
    name: "Brico",
    program: "Klantenkaart",
    country: "Belgium",
    emoji: "🇧🇪",
    color: "#E30613",
    code: "2740433348710",
    format: "CODE128",
    note: "Scan at checkout at Brico, BricoPlanit, and BricoCity for loyalty discounts."
  },
  {
    id: "gamma-be",
    name: "Gamma",
    program: "GAMMAplus",
    country: "Belgium",
    emoji: "🇧🇪",
    color: "#004684",
    code: "2617058456444",
    format: "CODE128",
    note: "Scan at checkout for GAMMAplus discounts in Belgium."
  },
  {
    id: "ikea-be",
    name: "IKEA",
    program: "IKEA Family",
    country: "Belgium",
    emoji: "🇧🇪",
    color: "#0058A3",
    code: "6275980174206936378",
    format: "QR",
    note: "Scan the QR code at the till for IKEA Family prices and free hot drinks."
  },

  {
    id: "decathlon-be",
    name: "Decathlon",
    program: "Decathlon Membership",
    country: "Belgium",
    emoji: "🇧🇪",
    color: "#3643BA",
    code: "2094818260655",
    format: "CODE128",
    note: "Scan at checkout for Decathlon Membership benefits."
  },
  // ─── Germany ──────────────────────────────────────────────────────
  {
    id: "ikea-de",
    name: "IKEA",
    program: "IKEA Family",
    country: "Germany",
    emoji: "🇩🇪",
    color: "#0058A3",
    code: "6275980248157427494",
    format: "QR",
    note: "Scan the QR code at the till for IKEA Family prices and free hot drinks."
  },

  {
    id: "decathlon-de",
    name: "Decathlon",
    program: "Decathlon Membership",
    country: "Germany",
    emoji: "🇩🇪",
    color: "#3643BA",
    code: "2094818260655",
    format: "CODE128",
    note: "Scan at checkout for Decathlon Membership benefits."
  },
  // ─── France ───────────────────────────────────────────────────────
  {
    id: "ikea-fr",
    name: "IKEA",
    program: "IKEA Family",
    country: "France",
    emoji: "🇫🇷",
    color: "#0058A3",
    code: "6275980184221371444",
    format: "QR",
    note: "Scan the QR code at the till for IKEA Family prices and free hot drinks."
  },
  {
    id: "decathlon-fr",
    name: "Decathlon",
    program: "Decathlon Membership",
    country: "France",
    emoji: "🇫🇷",
    color: "#3643BA",
    code: "2094818260655",
    format: "CODE128",
    note: "Scan at checkout for Decathlon Membership benefits."
  },
  {
    id: "monoprix",
    name: "Monoprix",
    program: "Carte M’",
    country: "France",
    emoji: "🇫🇷",
    color: "#E2001A",
    code: "9240236806085",
    format: "CODE128",
    note: "Scan at checkout for Carte M’ member prices and rewards."
  },
  {
    id: "picard",
    name: "Picard",
    program: "Picard&Nous",
    country: "France",
    emoji: "🇫🇷",
    color: "#004B8D",
    code: "9901048737686",
    format: "CODE128",
    note: "Scan at checkout for Picard&Nous immediate discounts and points."
  },

  // ─── Spain ────────────────────────────────────────────────────────
  {
    id: "ikea-es",
    name: "IKEA",
    program: "IKEA Family",
    country: "Spain",
    emoji: "🇪🇸",
    color: "#0058A3",
    code: "6275980223765091016",
    format: "QR",
    note: "Scan the QR code at the till for IKEA Family prices and free hot drinks."
  },

  {
    id: "decathlon-es",
    name: "Decathlon",
    program: "Decathlon Membership",
    country: "Spain",
    emoji: "🇪🇸",
    color: "#3643BA",
    code: "2094818260655",
    format: "CODE128",
    note: "Scan at checkout for Decathlon Membership benefits."
  },
  // ─── Italy ────────────────────────────────────────────────────────
  {
    id: "ikea-it",
    name: "IKEA",
    program: "IKEA Family",
    country: "Italy",
    emoji: "🇮🇹",
    color: "#0058A3",
    code: "6275980414965382483",
    format: "QR",
    note: "Scan the QR code at the till for IKEA Family prices and free hot drinks."
  },
  {
    id: "decathlon-it",
    name: "Decathlon",
    program: "Decathlon Membership",
    country: "Italy",
    emoji: "🇮🇹",
    color: "#3643BA",
    code: "2094818260655",
    format: "CODE128",
    note: "Scan at checkout for Decathlon Membership benefits."
  },
  {
    id: "ikea-at",
    name: "IKEA",
    program: "IKEA Family",
    country: "Austria",
    emoji: "🇦🇹",
    color: "#0058A3",
    code: "6275980217210766917",
    format: "QR",
    note: "Scan the QR code at the till for IKEA Family prices and free hot drinks."
  },
  {
    id: "ikea-pl",
    name: "IKEA",
    program: "IKEA Family",
    country: "Poland",
    emoji: "🇵🇱",
    color: "#0058A3",
    code: "6275980433544886640",
    format: "QR",
    note: "Scan the QR code at the till for IKEA Family prices and free hot drinks."
  },
  {
    id: "ikea-sk",
    name: "IKEA",
    program: "IKEA Family",
    country: "Slovakia",
    emoji: "🇸🇰",
    color: "#0058A3",
    code: "6275980443132417310",
    format: "QR",
    note: "Scan the QR code at the till for IKEA Family prices and free hot drinks."
  },
  {
    id: "ikea-hu",
    name: "IKEA",
    program: "IKEA Family",
    country: "Hungary",
    emoji: "🇭🇺",
    color: "#0058A3",
    code: "6275980421174879308",
    format: "QR",
    note: "Scan the QR code at the till for IKEA Family prices and free hot drinks."
  },
  {
    id: "ikea-hr",
    name: "IKEA",
    program: "IKEA Family",
    country: "Croatia",
    emoji: "🇭🇷",
    color: "#0058A3",
    code: "6275980477533322257",
    format: "QR",
    note: "Scan the QR code at the till for IKEA Family prices and free hot drinks."
  },
  {
    id: "ikea-ro",
    name: "IKEA",
    program: "IKEA Family",
    country: "Romania",
    emoji: "🇷🇴",
    color: "#0058A3",
    code: "6275980464582382168",
    format: "QR",
    note: "Scan the QR code at the till for IKEA Family prices and free hot drinks."
  },
  {
    id: "ikea-us",
    name: "IKEA",
    program: "IKEA Family",
    country: "United States",
    emoji: "🇺🇸",
    color: "#0058A3",
    code: "6275980382390315636",
    format: "QR",
    note: "Scan the QR code at the till for IKEA Family prices and free hot drinks."
  },
  {
    id: "kroger",
    name: "Kroger",
    program: "Kroger Plus Card",
    country: "United States",
    emoji: "🇺🇸",
    color: "#0056A8",
    code: "100000841105",
    format: "CODE128",
    note: "Scan at checkout for Kroger member prices."
  },
  {
    id: "walgreens-us",
    name: "Walgreens",
    program: "myWalgreens",
    country: "United States",
    emoji: "🇺🇸",
    color: "#E31837",
    code: "7122871960297",
    format: "CODE128",
    note: "Scan or enter this myWalgreens membership number at checkout for member prices."
  },
  {
    id: "staples-us",
    name: "Staples",
    program: "Easy Rewards",
    country: "United States",
    emoji: "🇺🇸",
    color: "#CC0000",
    code: "2474783905",
    format: "CODE128",
    note: "Scan or enter this Easy Rewards member number at checkout to earn points."
  },
  {
    id: "ikea-ca",
    name: "IKEA",
    program: "IKEA Family",
    country: "Canada",
    emoji: "🇨🇦",
    color: "#0058A3",
    code: "6275980397669039923",
    format: "QR",
    note: "Scan the QR code at the till for IKEA Family prices and free hot drinks."
  },
  {
    id: "ikea-ie",
    name: "IKEA",
    program: "IKEA Family",
    country: "Ireland",
    emoji: "🇮🇪",
    color: "#0058A3",
    code: "6275980453559419970",
    format: "QR",
    note: "Scan the QR code at the till for IKEA Family prices and free hot drinks."
  },

  // ─── Ireland ──────────────────────────────────────────────────────
  {
    id: "dunnes-stores",
    name: "Dunnes Stores",
    program: "VALUEclub",
    country: "Ireland",
    emoji: "🇮🇪",
    color: "#1A1A1A",
    code: "6017890100234642717",
    format: "CODE128",
    note: "Scan at checkout for Dunnes Stores VALUEclub."
  },
  {
    id: "supervalu",
    name: "SuperValu",
    program: "Real Rewards",
    country: "Ireland",
    emoji: "🇮🇪",
    color: "#E31837",
    code: "9826165504146180154",
    format: "CODE128",
    note: "Scan at the till for SuperValu Real Rewards prices."
  },
  {
    id: "lidl-ie",
    name: "Lidl Ireland",
    program: "Lidl Plus",
    country: "Ireland",
    emoji: "🇮🇪",
    color: "#0050AA",
    code: "775300070951705450",
    format: "QR",
    note: "Scan the QR code at the till for Lidl Plus Ireland prices."
  },
  {
    id: "boots-ie",
    name: "Boots Ireland",
    program: "Advantage Card",
    country: "Ireland",
    emoji: "🇮🇪",
    color: "#05054B",
    code: "633035700012201265537244",
    format: "CODE128",
    note: "Scan at the till for Boots Ireland Advantage Card prices."
  },
  {
    id: "holland-and-barrett-ie",
    name: "Holland & Barrett Ireland",
    program: "Rewards for Life",
    country: "Ireland",
    emoji: "🇮🇪",
    color: "#004F36",
    code: "2926002900576",
    format: "QR",
    note: "Scan the QR code at the till for Holland & Barrett Ireland member prices."
  },
  {
    id: "subway-ie",
    name: "Subway",
    program: "Subway Rewards",
    country: "Ireland",
    emoji: "🇮🇪",
    color: "#008C15",
    code: "1sIEc9Q||||",
    format: "QR",
    note: "Scan the QR code at the till for Subway Rewards."
  },

  // ─── Slovakia ─────────────────────────────────────────────────────
  {
    id: "billa-sk",
    name: "Billa",
    program: "Billa Bonus",
    country: "Slovakia",
    emoji: "🇸🇰",
    color: "#FFD200",
    code: "9940291487986",
    format: "CODE128",
    note: "Scan at checkout for Billa Bonus Club prices."
  },
  {
    id: "coop-jednota",
    name: "COOP Jednota",
    program: "Nákupná karta",
    country: "Slovakia",
    emoji: "🇸🇰",
    color: "#E30613",
    code: "9995901095686",
    format: "CODE128",
    note: "Scan at checkout for COOP Jednota discounts."
  },
  {
    id: "teta-sk",
    name: "Teta",
    program: "Teta klub",
    country: "Slovakia",
    emoji: "🇸🇰",
    color: "#E2007A",
    code: "0501900439728",
    format: "CODE128",
    note: "Scan at checkout for Teta klub member prices."
  },
  {
    id: "benu-sk",
    name: "BENU",
    program: "BENU karta",
    country: "Slovakia",
    emoji: "🇸🇰",
    color: "#007A33",
    code: "7700100256798",
    format: "CODE128",
    note: "Scan at checkout for BENU pharmacy member prices."
  },
  {
    id: "nay-sk",
    name: "NAY",
    program: "NAY Extra",
    country: "Slovakia",
    emoji: "🇸🇰",
    color: "#00509E",
    code: "6188867855784517",
    format: "CODE128",
    note: "Scan at checkout for NAY Extra Club member prices."
  },
  {
    id: "slovnaft",
    name: "Slovnaft",
    program: "Slovnaft Move",
    country: "Slovakia",
    emoji: "🇸🇰",
    color: "#FFD100",
    code: "9703112214657896",
    format: "CODE128",
    note: "Scan at the till for Slovnaft Move rewards."
  },
  {
    id: "kaufland-sk",
    name: "Kaufland",
    program: "Kaufland Card",
    country: "Slovakia",
    emoji: "🇸🇰",
    color: "#E10915",
    code: "6002110576153096",
    format: "CODE128",
    note: "Scan at checkout for Kaufland Card member prices."
  },
  {
    id: "dracik-sk",
    name: "Dráčik",
    program: "Dráčik karta",
    country: "Slovakia",
    emoji: "🇸🇰",
    color: "#E31E24",
    code: "9940109067782",
    format: "CODE128",
    note: "Scan at checkout for Dráčik member prices."
  },
  {
    id: "gate-sk",
    name: "Gate",
    program: "Gate karta",
    country: "Slovakia",
    emoji: "🇸🇰",
    color: "#111111",
    code: "3332842440629",
    format: "CODE128",
    note: "Scan at checkout for Gate member prices."
  },
  {
    id: "kraj-sk",
    name: "Kraj",
    program: "Kraj potraviny",
    country: "Slovakia",
    emoji: "🇸🇰",
    color: "#009444",
    code: "7770200062797",
    format: "CODE128",
    note: "Scan at checkout for Kraj potraviny member prices."
  },
  {
    id: "terno-sk",
    name: "Terno",
    program: "Terno karta",
    country: "Slovakia",
    emoji: "🇸🇰",
    color: "#D62828",
    code: "7770100086435",
    format: "CODE128",
    note: "Scan at checkout for Terno member prices."
  },
  {
    id: "plus-lekaren-sk",
    name: "PLUS Lekáreň",
    program: "PLUS Lekáreň karta",
    country: "Slovakia",
    emoji: "🇸🇰",
    color: "#00A651",
    code: "8800000045375",
    format: "CODE128",
    note: "Scan at checkout for PLUS Lekáreň member prices."
  }
];
