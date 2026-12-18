// Loyalty card data, mirroring stores.js on the web app.
//
// "bars" is the pre-computed CODE128 module string (1 = bar, 0 = space).
// Regenerate via tools/gen_bars.py if you add a new entry. QR codes are
// stored without a bar pattern and shown as an unsupported placeholder.

module Stores {

    function all() {
        return [
            {
                :id      => "deichmann",
                :name    => "Deichmann",
                :program => "DEICHMANN PLUS",
                :country => "UK",
                :code    => "405461300176801778",
                :format  => "QR",
                :color   => 0xE30613,
                :bars    => ""
            },
            {
                :id      => "tesco",
                :name    => "Tesco",
                :program => "Clubcard",
                :country => "UK",
                :code    => "634000020724155902",
                :format  => "CODE128",
                :color   => 0xEE1C2E,
                :bars    => "11010011100101001100001100010100011011001100110011001101001100010011101001100101110011001110001101011001100110110110011001100011101011"
            },
            {
                :id      => "sainsburys",
                :name    => "Sainsbury's",
                :program => "Nectar",
                :country => "UK",
                :code    => "9826300079614571032",
                :format  => "CODE128",
                :color   => 0xF06C00,
                :bars    => "110100111001111010001011100100110110110110001101100110010001111010110010000101011101100010011010000100100110001011110111011001110010110111001001100011101011"
            },
            {
                :id      => "boots",
                :name    => "Boots",
                :program => "Advantage",
                :country => "UK",
                :code    => "6330357000162650910",
                :format  => "CODE128",
                :color   => 0x05054B,
                :bars    => "110100111001010011000011011011000100010001101011000010011011001100100111011001110010011011000101110111101101101011110111010011101100101000111101100011101011"
            },
            {
                :id      => "coop",
                :name    => "Co-op",
                :program => "Membership",
                :country => "UK",
                :code    => "633174913710764145",
                :format  => "QR",
                :color   => 0x00B1E7,
                :bars    => ""
            },
            {
                :id      => "lidl",
                :name    => "Lidl",
                :program => "Lidl Plus",
                :country => "UK",
                :code    => "774400099349337560",
                :format  => "QR",
                :color   => 0x0050AA,
                :bars    => ""
            },
            {
                :id      => "waitrose",
                :name    => "Waitrose",
                :program => "myWaitrose",
                :country => "UK",
                :code    => "9210315518079511",
                :format  => "CODE128",
                :color   => 0x224534,
                :bars    => "110100111001010111100011001000100110110001101110100011011001110010100110001001011110100011000100100110010100001100011101011"
            },
            {
                :id      => "ikea",
                :name    => "IKEA",
                :program => "IKEA Family",
                :country => "UK",
                :code    => "6275980194671974316",
                :format  => "QR",
                :color   => 0x0058A3,
                :bars    => ""
            },
            {
                :id      => "morrisons",
                :name    => "Morrisons",
                :program => "More Card",
                :country => "UK",
                :code    => "9826135902917828638",
                :format  => "CODE128",
                :color   => 0x007B3D,
                :bars    => "110100111001111010001011100100110100110111001110001101011001100110111101101101100001010011100110100101001100001011110111011101001100100100111101100011101011"
            },
            {
                :id      => "holland-and-barrett",
                :name    => "Holland & Barrett",
                :program => "Rewards for Life",
                :country => "UK",
                :code    => "2916057889889",
                :format  => "QR",
                :color   => 0x004F36,
                :bars    => ""
            },
            {
                :id      => "asda",
                :name    => "Asda",
                :program => "Asda Rewards",
                :country => "UK",
                :code    => "9939000683425422",
                :format  => "CODE128",
                :color   => 0x78BE20,
                :bars    => "110100111001011101111011010001000110110011001001100100010111100100101101110001110101100011001110100100111100101100011101011"
            },
            {
                :id      => "iceland",
                :name    => "Iceland",
                :program => "Bonus Card",
                :country => "UK",
                :code    => "633204003067855240700073",
                :format  => "CODE128",
                :color   => 0xE2001A,
                :bars    => "11010011100101001100001100011011010010001100110110011001101101100010000101100100111100101101110001011000101000101100001001101100110010000110100100010001101100011101011"
            },
            {
                :id      => "spar",
                :name    => "SPAR",
                :program => "SPAR Rewards",
                :country => "UK",
                :code    => "7261000082578",
                :format  => "CODE128",
                :color   => 0x00843D,
                :bars    => "110100111001001100001011001000010110110011001101100110010010011110111011010001011110111011101001100110110111101100011101011"
            },
            {
                :id      => "east-of-england-coop",
                :name    => "East of England Co-op",
                :program => "Membership",
                :country => "UK",
                :code    => "15106926042",
                :format  => "CODE128",
                :color   => 0x005DAA,
                :bars    => "1101001110010111001100110010001001011001000011100100110100100011001011110111011001110010101000011001100011101011"
            },
            {
                :id      => "midcounties-coop",
                :name    => "Midcounties Co-op",
                :program => "Your Co-op Membership",
                :country => "UK",
                :code    => "633174950214486239",
                :format  => "CODE128",
                :color   => 0x0076A8,
                :bars    => "11010011100101001100001101100011010000110010101111010001100110011010011001110111011101101111000101011010001000110100011101100011101011"
            },
            {
                :id      => "southern-coop",
                :name    => "Southern Co-op",
                :program => "Membership",
                :country => "UK",
                :code    => "704202500000874535",
                :format  => "CODE128",
                :color   => 0x006B54,
                :bars    => "11010011100101100001001011011100011001100110110001011101101100110011011001100111100101001011101100010001000110111010111101100011101011"
            },
            {
                :id      => "superdrug",
                :name    => "Superdrug",
                :program => "Health & Beautycard",
                :country => "UK",
                :code    => "2661668279412",
                :format  => "CODE128",
                :color   => 0xE6007E,
                :bars    => "110100111001110010011011001000010100100001101001001111010001111010110001000101011110111011001110010111010111101100011101011"
            },
            {
                :id      => "john-lewis",
                :name    => "John Lewis",
                :program => "My John Lewis",
                :country => "UK",
                :code    => "8018505410660615322978",
                :format  => "CODE128",
                :color   => 0x1A1A1A,
                :bars    => "110100111001010011110011001110010110001011101110101100011001000100100100001101001100100010111001100110001101101110011001011000010100111000101101100011101011"
            },
            {
                :id      => "greggs",
                :name    => "Greggs",
                :program => "Greggs App",
                :country => "UK",
                :code    => "d711f8e3-1b19-4e15-91fa-de104b470fd8",
                :format  => "QR",
                :color   => 0x00558F,
                :bars    => ""
            },
            {
                :id      => "starbucks",
                :name    => "Starbucks",
                :program => "Starbucks Rewards",
                :country => "UK",
                :code    => "*$|001|01468e07-cde5-4fae-96a4-c0ec34bd1bcb",
                :format  => "QR",
                :color   => 0x00704A,
                :bars    => ""
            },
            {
                :id      => "bp",
                :name    => "BP",
                :program => "BPme Rewards",
                :country => "UK",
                :code    => "705676600030062842",
                :format  => "CODE128",
                :color   => 0x007A33,
                :bars    => "11010011100101100001001110001011011001010000111011110101101100110011011011000100110010001110011010010110111000100010110001100011101011"
            },
            {
                :id      => "shell",
                :name    => "Shell",
                :program => "Shell GO+ Rewards",
                :country => "UK",
                :code    => "2917505559521",
                :format  => "CODE128",
                :color   => 0xDD1D21,
                :bars    => "110100111001110011001010011100110110001011101110100011011100011010110111000101011110111010011100110111010011001100011101011"
            },
            {
                :id      => "marks-and-spencer",
                :name    => "M&S",
                :program => "Sparks",
                :country => "UK",
                :code    => "982601331165745325",
                :format  => "CODE128",
                :color   => 0x1A1A1A,
                :bars    => "11010011100111101000101110010011011001101100101000110001100010010010010110000100001100101101110111011100101100101110110001100011101011"
            },
            {
                :id      => "b-and-q",
                :name    => "B&Q",
                :program => "B&Q Club",
                :country => "UK",
                :code    => "6356669357327825",
                :format  => "CODE128",
                :color   => 0xF36F21,
                :bars    => "110100111001010011000011100010110100100001101010001111011101101000110001101101100001010011100101100100110111001100011101011"
            },
            {
                :id      => "pets-at-home",
                :name    => "Pets at Home",
                :program => "Pets Club",
                :country => "UK",
                :code    => "6300068421136533",
                :format  => "CODE128",
                :color   => 0x00833E,
                :bars    => "110100111001010011000011011001100100110010001001111010011011100100100110111001001011000010100011000100111100101100011101011"
            },
            {
                :id      => "decathlon-uk",
                :name    => "Decathlon",
                :program => "Decathlon Membership",
                :country => "GB",
                :code    => "2094818260655",
                :format  => "CODE128",
                :color   => 0x3643BA,
                :bars    => "110100111001100100111010001011110100101111001001001111011101111010100101100001011110111011011100100100001101001100011101011"
            },
            {
                :id      => "hobbycraft",
                :name    => "Hobbycraft",
                :program => "Hobbycraft Club",
                :country => "GB",
                :code    => "621000071381312",
                :format  => "CODE128",
                :color   => 0xE5007E,
                :bars    => "11010011100111100010101100100010011011001100100110001001001101110010010111100110110001101011110111011001110010111101101101100011101011"
            },
            {
                :id      => "petplace",
                :name    => "Petplace",
                :program => "Petplace loyalty card",
                :country => "GB",
                :code    => "40016115",
                :format  => "CODE128",
                :color   => 0xF39200,
                :bars    => "1101001110011000101000110011011001100100001010111001100100101111001100011101011"
            },
            {
                :id      => "hollybush",
                :name    => "Hollybush",
                :program => "Hollybush loyalty card",
                :country => "GB",
                :code    => "V9KERA4B",
                :format  => "CODE128",
                :color   => 0x5B2C6F,
                :bars    => "110100100001110101100011100101100101100011101000110100011000101110101000110001100100111010001011000100110010001100011101011"
            },
            {
                :id      => "polhill",
                :name    => "Polhill",
                :program => "Polhill customer card",
                :country => "GB",
                :code    => "VCMATW37",
                :format  => "CODE128",
                :color   => 0x8CC63F,
                :bars    => "110100100001110101100010001000110101110110001010001100011011100010111010001101100101110011101101110101001100001100011101011"
            },
            {
                :id      => "camden-garden",
                :name    => "Camden Garden Centre",
                :program => "Reward Card",
                :country => "GB",
                :code    => "VTBC9BCE",
                :format  => "CODE128",
                :color   => 0x4B8B3B,
                :bars    => "110100100001110101100011011100010100010110001000100011011100101100100010110001000100011010001101000100010001101100011101011"
            },
            {
                :id      => "squires",
                :name    => "Squire's Garden Centres",
                :program => "Friends of Squire's",
                :country => "GB",
                :code    => "VM746B6L",
                :format  => "CODE128",
                :color   => 0xA60B47,
                :bars    => "110100100001110101100010111011000111011011101100100111011001110100100010110001100111010010001101110100111101001100011101011"
            },
            {
                :id      => "ryman",
                :name    => "Ryman",
                :program => "Ryman Rewards",
                :country => "GB",
                :code    => "RR-1845854",
                :format  => "CODE128",
                :color   => 0xE30613,
                :bars    => "1101001000011000101110110001011101001101110010011100110111010011001100100111011011100100111010011001101110010011001001110101000111101100011101011"
            },
            {
                :id      => "costa",
                :name    => "Costa Coffee",
                :program => "Costa Club",
                :country => "GB",
                :code    => "9980001899107000329896",
                :format  => "QR",
                :color   => 0xA31E22,
                :bars    => ""
            },
            {
                :id      => "waterstones",
                :name    => "Waterstones",
                :program => "Waterstones Plus",
                :country => "GB",
                :code    => "9826157792282603",
                :format  => "QR",
                :color   => 0x7AB929,
                :bars    => ""
            },
            {
                :id      => "nandos",
                :name    => "Nando’s",
                :program => "Nando’s Card",
                :country => "GB",
                :code    => "18329830653385",
                :format  => "QR",
                :color   => 0xE4002B,
                :bars    => ""
            },
            {
                :id      => "screwfix",
                :name    => "Screwfix",
                :program => "Screwfix Card",
                :country => "GB",
                :code    => "{\"uid\":\"03AECC76-DED6-4687-AFDB-74C3BB19D3C6\",\"os\":\"i\"}",
                :format  => "QR",
                :color   => 0x005DAA,
                :bars    => ""
            },
            {
                :id      => "matalan",
                :name    => "Matalan",
                :program => "Matalan Me Rewards",
                :country => "GB",
                :code    => "060000062828071",
                :format  => "CODE128",
                :color   => 0xD22630,
                :bars    => "11010011100100110010001101100110011011001100100110010001110011010011100110100100110001001011110111010011100110100100110001100011101011"
            },
            {
                :id      => "cex",
                :name    => "CeX",
                :program => "CeX Membership",
                :country => "GB",
                :code    => "9209 9650 0752 8348 62",
                :format  => "QR",
                :color   => 0xED1C24,
                :bars    => ""
            },
            {
                :id      => "space-nk",
                :name    => "Space NK",
                :program => "NDULGE Rewards",
                :country => "GB",
                :code    => "63385296148182195824",
                :format  => "CODE128",
                :color   => 0x111111,
                :bars    => "1101001110010100110000100011000101101110001010111100010100110011101001011110010010011110110010111001110110001011101001100100011101101100011101011"
            },
            {
                :id      => "booths",
                :name    => "Booths",
                :program => "Booths Card",
                :country => "GB",
                :code    => "6195428",
                :format  => "CODE128",
                :color   => 0x20265B,
                :bars    => "110100111001100100001010111101000101101110001011110111011101001100110000100101100011101011"
            },
            {
                :id      => "pret",
                :name    => "Pret A Manger",
                :program => "Pret Perks",
                :country => "GB",
                :code    => "PR65Z5VZ2S5Q",
                :format  => "QR",
                :color   => 0x9E1B32,
                :bars    => ""
            },
            {
                :id      => "adidas",
                :name    => "adidas",
                :program => "adiClub",
                :country => "GB",
                :code    => "ADIGB68203604368",
                :format  => "QR",
                :color   => 0x000000,
                :bars    => ""
            },
            {
                :id      => "lego",
                :name    => "LEGO",
                :program => "LEGO Insiders",
                :country => "GB",
                :code    => "838628484",
                :format  => "CODE128",
                :color   => 0xD01012,
                :bars    => "11010011100101111001001111010010011100110100111011101101011110111011001001110110010011101100011101011"
            },
            {
                :id      => "schuh",
                :name    => "schuh",
                :program => "THE SCHUH CLUB",
                :country => "GB",
                :code    => "LOY-CAR-7358947",
                :format  => "CODE128",
                :color   => 0x68E1FD,
                :bars    => "11010010000100011011101000111011011101101000100110111001000100011010100011000110001011101001101110011101101110110010111001101110010011101001100111001011001100100111011101101110100001001101100011101011"
            },
            {
                :id      => "uniqlo-uk",
                :name    => "UNIQLO",
                :program => "UNIQLO Membership",
                :country => "GB",
                :code    => "7025791328112",
                :format  => "EAN13",
                :color   => 0xFF0000,
                :bars    => "10100011010011011011000100100010001011011001101010100001011011001001000110011011001101101100101"
            },
            {
                :id      => "albert-heijn",
                :name    => "Albert Heijn",
                :program => "Bonuskaart",
                :country => "NL",
                :code    => "2623068685576",
                :format  => "CODE128",
                :color   => 0x0072CE,
                :bars    => "110100111001110010011011101101110100110010001111010010010011110010111011010001011110111011001110100110010111001100011101011"
            },
            {
                :id      => "jumbo",
                :name    => "Jumbo",
                :program => "Extra's",
                :country => "NL",
                :code    => "2622354259057",
                :format  => "CODE128",
                :color   => 0xFCD200,
                :bars    => "110100111001110010011011001110100100010001101011011100011100011010100010011001011110111011101101110110010010001100011101011"
            },
            {
                :id      => "kruidvat",
                :name    => "Kruidvat",
                :program => "Voordeelkaart",
                :country => "NL",
                :code    => "2621922639734",
                :format  => "CODE128",
                :color   => 0x005CA9,
                :bars    => "110100111001110010011011011100100101011110001110010011011010001000100001101001011110111011001001110110110111101100011101011"
            },
            {
                :id      => "etos",
                :name    => "Etos",
                :program => "Mijn Etos",
                :country => "NL",
                :code    => "2621382112914",
                :format  => "CODE128",
                :color   => 0x9CC9B2,
                :bars    => "110100111001110010011011011100100100011000101101110010010110011100111101101101011110111011001001110111101001001100011101011"
            },
            {
                :id      => "gamma",
                :name    => "Gamma",
                :program => "Voordeelpas",
                :country => "NL",
                :code    => "2582000000344",
                :format  => "CODE128",
                :color   => 0x004684,
                :bars    => "110100111001110010110010010011110110110011001101100110011011001100100010110001011110111011001001110110010111001100011101011"
            },
            {
                :id      => "praxis",
                :name    => "Praxis",
                :program => "Praxis Plus",
                :country => "NL",
                :code    => "2742105072770",
                :format  => "CODE128",
                :color   => 0xFFD500,
                :bars    => "110100111001110110010010110111000110010001001100010111010011000010111101110101011110111010011101100101100010001100011101011"
            },
            {
                :id      => "karwei",
                :name    => "Karwei",
                :program => "Club Karwei",
                :country => "NL",
                :code    => "2619105093305",
                :format  => "CODE128",
                :color   => 0x1A1A1A,
                :bars    => "110100111001110010011011001011100110010001001100010111010100011110110110110001011110111011011100100111011000101100011101011"
            },
            {
                :id      => "decathlon",
                :name    => "Decathlon",
                :program => "Decathlon Membership",
                :country => "NL",
                :code    => "2094818260655",
                :format  => "CODE128",
                :color   => 0x3643BA,
                :bars    => "110100111001100100111010001011110100101111001001001111011101111010100101100001011110111011011100100100001101001100011101011"
            },
            {
                :id      => "gall-and-gall",
                :name    => "Gall & Gall",
                :program => "Mijn Gall & Gall",
                :country => "NL",
                :code    => "2622509075464",
                :format  => "EAN13",
                :color   => 0xD71920,
                :bars    => "10101011110010011001101101110010001101001011101010111001010001001001110101110010100001011100101"
            },
            {
                :id      => "ici-paris-xl",
                :name    => "ICI PARIS XL",
                :program => "ICI Member Card",
                :country => "NL",
                :code    => "2620420596976",
                :format  => "CODE128",
                :color   => 0x7B2D83,
                :bars    => "110100111001110010011011001001110101101110001000100110010111100010111101010001011110111011001110100101011110001100011101011"
            },
            {
                :id      => "dekamarkt",
                :name    => "DekaMarkt",
                :program => "Goed voor elkaar",
                :country => "NL",
                :code    => "2601539880255",
                :format  => "CODE128",
                :color   => 0x007A3D,
                :bars    => "110100111001110010011011001101100110111011101111010001010100111100111001011001011110111011011100100101101110001100011101011"
            },
            {
                :id      => "welkoop",
                :name    => "Welkoop",
                :program => "Welkoop klantenpas",
                :country => "NL",
                :code    => "2800000000445553",
                :format  => "CODE128",
                :color   => 0x007A53,
                :bars    => "110100111001110011010011011001100110110011001101100110011011001100100011011101110100011011011101110100001101001100011101011"
            },
            {
                :id      => "xenos-nl",
                :name    => "Xenos",
                :program => "Xtra Xenos",
                :country => "NL",
                :code    => "9690006406265",
                :format  => "QR",
                :color   => 0x009D9A,
                :bars    => ""
            },
            {
                :id      => "air-miles",
                :name    => "Air Miles",
                :program => "Air Miles",
                :country => "NL",
                :code    => "2604965160861",
                :format  => "CODE128",
                :color   => 0xE6007E,
                :bars    => "110100111001110010011010010001100101111000101101110100011101111010111101001001011110111010011100110100111001101100011101011"
            },
            {
                :id      => "primera",
                :name    => "Primera",
                :program => "PrimeraPas",
                :country => "NL",
                :code    => "2630025587224",
                :format  => "CODE128",
                :color   => 0xD00070,
                :bars    => "110100111001110010011011011011000110011001101110100011011110010100110011101001011110111011001001110101000111101100011101011"
            },
            {
                :id      => "daka",
                :name    => "DAKA",
                :program => "DAKA Account",
                :country => "NL",
                :code    => "8134606",
                :format  => "CODE128",
                :color   => 0xE30613,
                :bars    => "110100111001001011110010001011000111011110101011110111011001110100100111001101100011101011"
            },
            {
                :id      => "toolstation-nl",
                :name    => "Toolstation",
                :program => "PRO-kaart",
                :country => "NL",
                :code    => "CWW02997036",
                :format  => "QR",
                :color   => 0x005DAA,
                :bars    => ""
            },
            {
                :id      => "hubo",
                :name    => "Hubo",
                :program => "Hubo Club",
                :country => "NL",
                :code    => "2710000031116",
                :format  => "CODE128",
                :color   => 0xFFD200,
                :bars    => "110100111001110110010011001000100110110011001101100110011011000110110001001001011110111011001110100100110111001100011101011"
            },
            {
                :id      => "groenrijk",
                :name    => "GroenRijk",
                :program => "GroenRijk klantenkaart",
                :country => "NL",
                :code    => "00000000014678",
                :format  => "CODE128",
                :color   => 0x008D36,
                :bars    => "1101001110011011001100110110011001101100110011011001100110011011001011100011011000010100100010011001100011101011"
            },
            {
                :id      => "intratuin",
                :name    => "Intratuin",
                :program => "Intratuin Extra",
                :country => "NL",
                :code    => "95012345678903",
                :format  => "QR",
                :color   => 0x009D4A,
                :bars    => ""
            },
            {
                :id      => "hema",
                :name    => "HEMA",
                :program => "HEMA pas",
                :country => "NL",
                :code    => "CUSTOMER_V2|a40e41ba-94e6-4b38-b375-81e19cabe312|211362738|de|true|",
                :format  => "QR",
                :color   => 0xE30613,
                :bars    => ""
            },
            {
                :id      => "scapino",
                :name    => "Scapino",
                :program => "Scapino Extra's",
                :country => "NL",
                :code    => "7220240168",
                :format  => "QR",
                :color   => 0xE2001A,
                :bars    => ""
            },
            {
                :id      => "vanharen",
                :name    => "vanHaren",
                :program => "vanHaren PLUS",
                :country => "NL",
                :code    => "405461300176798795",
                :format  => "QR",
                :color   => 0x005A9C,
                :bars    => ""
            },
            {
                :id      => "hornbach",
                :name    => "Hornbach",
                :program => "Hornbach klantenkaart",
                :country => "NL",
                :code    => "9HB2010079264",
                :format  => "QR",
                :color   => 0xFF6600,
                :bars    => ""
            },
            {
                :id      => "lidl-nl",
                :name    => "Lidl",
                :program => "Lidl Plus",
                :country => "NL",
                :code    => "77310001173194872",
                :format  => "QR",
                :color   => 0x0050AA,
                :bars    => ""
            },
            {
                :id      => "holland-and-barrett-nl",
                :name    => "Holland & Barrett",
                :program => "Mijn H&B",
                :country => "NL",
                :code    => "2916002801638",
                :format  => "QR",
                :color   => 0x004F36,
                :bars    => ""
            },
            {
                :id      => "plus-nl",
                :name    => "PLUS",
                :program => "PLUSpunten",
                :country => "NL",
                :code    => "6064365152104089139",
                :format  => "QR",
                :color   => 0x78A22F,
                :bars    => ""
            },
            {
                :id      => "vomar-nl",
                :name    => "Vomar",
                :program => "Klant-is-Koning",
                :country => "NL",
                :code    => "2621504383451",
                :format  => "EAN13",
                :color   => 0xE30613,
                :bars    => "10101011110010011011001101110010001101001110101010100001010010001000010101110010011101100110101"
            },
            {
                :id      => "kruidvat-nl",
                :name    => "Kruidvat",
                :program => "Kruidvat Club",
                :country => "NL",
                :code    => "2622020431657",
                :format  => "EAN13",
                :color   => 0xE30613,
                :bars    => "10101011110010011001101101001110010011010011101010101110010000101100110101000010011101000100101"
            },
            {
                :id      => "intersport-nl",
                :name    => "INTERSPORT",
                :program => "INTERSPORT CLUB",
                :country => "NL",
                :code    => "223330005028151",
                :format  => "CODE128",
                :color   => 0x00579B,
                :bars    => "11010011100110011101001010001100011011011000110110011001100010111011100110100101110011001011110111010011100110100011001001100011101011"
            },
            {
                :id      => "canda-nl",
                :name    => "C&A",
                :program => "C&A for you",
                :country => "NL",
                :code    => "701220011658355871",
                :format  => "ITF",
                :color   => 0xD71920,
                :bars    => "101010101000111000111011101000101011100010111010001000111010001011101110100011101000100010111011100010111010001011100011101000101011100010111010001010001010111011100011101"
            },
            {
                :id      => "uniqlo-nl",
                :name    => "UNIQLO",
                :program => "UNIQLO Membership",
                :country => "NL",
                :code    => "7026522657280",
                :format  => "EAN13",
                :color   => 0xFF0000,
                :bars    => "10100011010011011010111101110010010011001101101010101000010011101000100110110010010001110010101"
            },
            {
                :id      => "mediamarkt-nl",
                :name    => "MediaMarkt",
                :program => "myMediaMarkt",
                :country => "NL",
                :code    => "9813100949706617",
                :format  => "QR",
                :color   => 0xDF0000,
                :bars    => ""
            },
            {
                :id      => "hoogvliet",
                :name    => "Hoogvliet",
                :program => "Hoogvliet klantenkaart",
                :country => "NL",
                :code    => "2622375814778",
                :format  => "CODE128",
                :color   => 0x00A9E0,
                :bars    => "110100111001110010011011001110100100011010001110110001010011001110111101110101011110111011101001100111100100101100011101011"
            },
            {
                :id      => "hunkemoller-nl",
                :name    => "Hunkemöller",
                :program => "My Hunkemöller membercard",
                :country => "NL",
                :code    => "7856464106654898590",
                :format  => "CODE128",
                :color   => 0x8A1538,
                :bars    => "110100111001100001010011100010110101110001101100010001010011001000100101100001110111011011110100010111000110101011110111010011101100101000110001100011101011"
            },
            {
                :id      => "hunkemoller-be",
                :name    => "Hunkemöller",
                :program => "My Hunkemöller membercard",
                :country => "BE",
                :code    => "7856464106654898590",
                :format  => "CODE128",
                :color   => 0x8A1538,
                :bars    => "110100111001100001010011100010110101110001101100010001010011001000100101100001110111011011110100010111000110101011110111010011101100101000110001100011101011"
            },
            {
                :id      => "hunkemoller-de",
                :name    => "Hunkemöller",
                :program => "My Hunkemöller membercard",
                :country => "DE",
                :code    => "7856464106654898590",
                :format  => "CODE128",
                :color   => 0x8A1538,
                :bars    => "110100111001100001010011100010110101110001101100010001010011001000100101100001110111011011110100010111000110101011110111010011101100101000110001100011101011"
            },
            {
                :id      => "hunkemoller-fr",
                :name    => "Hunkemöller",
                :program => "My Hunkemöller membercard",
                :country => "FR",
                :code    => "7856464106654898590",
                :format  => "CODE128",
                :color   => 0x8A1538,
                :bars    => "110100111001100001010011100010110101110001101100010001010011001000100101100001110111011011110100010111000110101011110111010011101100101000110001100011101011"
            },
            {
                :id      => "hunkemoller-at",
                :name    => "Hunkemöller",
                :program => "My Hunkemöller membercard",
                :country => "AT",
                :code    => "7856464106654898590",
                :format  => "CODE128",
                :color   => 0x8A1538,
                :bars    => "110100111001100001010011100010110101110001101100010001010011001000100101100001110111011011110100010111000110101011110111010011101100101000110001100011101011"
            },
            {
                :id      => "ikea-nl",
                :name    => "IKEA",
                :program => "IKEA Family",
                :country => "NL",
                :code    => "6275980153791805313",
                :format  => "QR",
                :color   => 0x0058A3,
                :bars    => ""
            },
            {
                :id      => "brico",
                :name    => "Brico",
                :program => "Klantenkaart",
                :country => "BE",
                :code    => "2740433348710",
                :format  => "CODE128",
                :color   => 0xE30613,
                :bars    => "110100111001110110010011000101000101100011101010001100011101110110100110100001011110111010011101100110010001001100011101011"
            },
            {
                :id      => "gamma-be",
                :name    => "Gamma",
                :program => "GAMMAplus",
                :country => "BE",
                :code    => "2617058456444",
                :format  => "CODE128",
                :color   => 0x004684,
                :bars    => "110100111001110010011010011100110100010011001001111010011100010110100011011101011110111011001001110100100001101100011101011"
            },
            {
                :id      => "lidl-be",
                :name    => "Lidl",
                :program => "Lidl Plus",
                :country => "BE",
                :code    => "77320001805457541",
                :format  => "QR",
                :color   => 0x0050AA,
                :bars    => ""
            },
            {
                :id      => "ikea-be",
                :name    => "IKEA",
                :program => "IKEA Family",
                :country => "BE",
                :code    => "6275980174206936378",
                :format  => "QR",
                :color   => 0x0058A3,
                :bars    => ""
            },
            {
                :id      => "decathlon-be",
                :name    => "Decathlon",
                :program => "Decathlon Membership",
                :country => "BE",
                :code    => "2094818260655",
                :format  => "CODE128",
                :color   => 0x3643BA,
                :bars    => "110100111001100100111010001011110100101111001001001111011101111010100101100001011110111011011100100100001101001100011101011"
            },
            {
                :id      => "lidl-de",
                :name    => "Lidl",
                :program => "Lidl Plus",
                :country => "DE",
                :code    => "774900097838682090",
                :format  => "QR",
                :color   => 0x0050AA,
                :bars    => ""
            },
            {
                :id      => "ikea-de",
                :name    => "IKEA",
                :program => "IKEA Family",
                :country => "DE",
                :code    => "6275980248157427494",
                :format  => "QR",
                :color   => 0x0058A3,
                :bars    => ""
            },
            {
                :id      => "decathlon-de",
                :name    => "Decathlon",
                :program => "Decathlon Membership",
                :country => "DE",
                :code    => "2094818260655",
                :format  => "CODE128",
                :color   => 0x3643BA,
                :bars    => "110100111001100100111010001011110100101111001001001111011101111010100101100001011110111011011100100100001101001100011101011"
            },
            {
                :id      => "c-and-a-de",
                :name    => "C&A",
                :program => "C&A for you",
                :country => "DE",
                :code    => "701220002658523221",
                :format  => "ITF",
                :color   => 0xF9B936,
                :bars    => "101010101000111000111011101000101011100010111010001000111010101110001110001010111000100010111011100010111010001011101000111010100011101110001010100010001110101011100011101"
            },
            {
                :id      => "mediamarkt-de",
                :name    => "MediaMarkt",
                :program => "myMediaMarkt",
                :country => "DE",
                :code    => "9814913954741486",
                :format  => "QR",
                :color   => 0xDF0000,
                :bars    => ""
            },
            {
                :id      => "saturn",
                :name    => "Saturn",
                :program => "mySaturn",
                :country => "DE",
                :code    => "9814913954741486",
                :format  => "QR",
                :color   => 0xFF0000,
                :bars    => ""
            },
{
                :id      => "ikea-fr",
                :name    => "IKEA",
                :program => "IKEA Family",
                :country => "FR",
                :code    => "6275980184221371444",
                :format  => "QR",
                :color   => 0x0058A3,
                :bars    => ""
            },
            {
                :id      => "decathlon-fr",
                :name    => "Decathlon",
                :program => "Decathlon Membership",
                :country => "FR",
                :code    => "2094818260655",
                :format  => "CODE128",
                :color   => 0x3643BA,
                :bars    => "110100111001100100111010001011110100101111001001001111011101111010100101100001011110111011011100100100001101001100011101011"
            },
{
                :id      => "monoprix",
                :name    => "Monoprix",
                :program => "Carte M’",
                :country => "FR",
                :code    => "9240236806085",
                :format  => "CODE128",
                :color   => 0xE2001A,
                :bars    => "110100111001010111100011000101000111011011101000010011010011001000100011001001011110111011011100100110010111001100011101011"
            },
            {
                :id      => "picard",
                :name    => "Picard",
                :program => "Picard&Nous",
                :country => "FR",
                :code    => "9901048737686",
                :format  => "CODE128",
                :color   => 0x004B8D,
                :bars    => "110100111001011101111011001101100100100011001111001010010001101000100001001101011110111011001110100110000101001100011101011"
            },
            {
                :id      => "ikea-es",
                :name    => "IKEA",
                :program => "IKEA Family",
                :country => "ES",
                :code    => "6275980223765091016",
                :format  => "QR",
                :color   => 0x0058A3,
                :bars    => ""
            },
            {
                :id      => "decathlon-es",
                :name    => "Decathlon",
                :program => "Decathlon Membership",
                :country => "ES",
                :code    => "2094818260655",
                :format  => "CODE128",
                :color   => 0x3643BA,
                :bars    => "110100111001100100111010001011110100101111001001001111011101111010100101100001011110111011011100100100001101001100011101011"
            },
            {
                :id      => "dia-es",
                :name    => "Dia",
                :program => "CLUB Dia",
                :country => "ES",
                :code    => "2811480890979",
                :format  => "EAN13",
                :color   => 0xE30613,
                :bars    => "10101101110011001011001101000110110111010011101010100100011101001110010111010010001001110100101"
            },
{
                :id      => "ikea-it",
                :name    => "IKEA",
                :program => "IKEA Family",
                :country => "IT",
                :code    => "6275980414965382483",
                :format  => "QR",
                :color   => 0x0058A3,
                :bars    => ""
            },
            {
                :id      => "decathlon-it",
                :name    => "Decathlon",
                :program => "Decathlon Membership",
                :country => "IT",
                :code    => "2094818260655",
                :format  => "CODE128",
                :color   => 0x3643BA,
                :bars    => "110100111001100100111010001011110100101111001001001111011101111010100101100001011110111011011100100100001101001100011101011"
            },
            {
                :id      => "decathlon-at",
                :name    => "Decathlon",
                :program => "Decathlon Membership",
                :country => "AT",
                :code    => "2094820744693",
                :format  => "CODE128",
                :color   => 0x3643BA,
                :bars    => "110100111001100100111010001011110100100111101001100010010001101110101100100001110101111011001011100110010011101100011101011"
            },
            {
                :id      => "mediamarkt-at",
                :name    => "MediaMarkt",
                :program => "myMediaMarkt",
                :country => "AT",
                :code    => "9814301004004399",
                :format  => "QR",
                :color   => 0xDF0000,
                :bars    => ""
            },
            {
                :id      => "mediamarkt-be",
                :name    => "MediaMarkt",
                :program => "myMediaMarkt",
                :country => "BE",
                :code    => "9813200924524110",
                :format  => "QR",
                :color   => 0xDF0000,
                :bars    => ""
            },
            {
                :id      => "decathlon-pl",
                :name    => "Decathlon",
                :program => "Decathlon Membership",
                :country => "PL",
                :code    => "2094820744693",
                :format  => "CODE128",
                :color   => 0x3643BA,
                :bars    => "110100111001100100111010001011110100100111101001100010010001101110101100100001110101111011001011100110010011101100011101011"
            },
            {
                :id      => "mediamarkt-pl",
                :name    => "MediaMarkt",
                :program => "myMediaMarkt",
                :country => "PL",
                :code    => "9814800945917428",
                :format  => "QR",
                :color   => 0xDF0000,
                :bars    => ""
            },
            {
                :id      => "decathlon-hu",
                :name    => "Decathlon",
                :program => "Decathlon Membership",
                :country => "HU",
                :code    => "2094820744693",
                :format  => "CODE128",
                :color   => 0x3643BA,
                :bars    => "110100111001100100111010001011110100100111101001100010010001101110101100100001110101111011001011100110010011101100011101011"
            },
            {
                :id      => "decathlon-hr",
                :name    => "Decathlon",
                :program => "Decathlon Membership",
                :country => "HR",
                :code    => "2094820744693",
                :format  => "CODE128",
                :color   => 0x3643BA,
                :bars    => "110100111001100100111010001011110100100111101001100010010001101110101100100001110101111011001011100110010011101100011101011"
            },
            {
                :id      => "ikea-at",
                :name    => "IKEA",
                :program => "IKEA Family",
                :country => "AT",
                :code    => "6275980217210766917",
                :format  => "QR",
                :color   => 0x0058A3,
                :bars    => ""
            },
            {
                :id      => "ikea-pl",
                :name    => "IKEA",
                :program => "IKEA Family",
                :country => "PL",
                :code    => "6275980433544886640",
                :format  => "QR",
                :color   => 0x0058A3,
                :bars    => ""
            },
            {
                :id      => "ikea-sk",
                :name    => "IKEA",
                :program => "IKEA Family",
                :country => "SK",
                :code    => "6275980443132417310",
                :format  => "QR",
                :color   => 0x0058A3,
                :bars    => ""
            },
            {
                :id      => "ikea-hu",
                :name    => "IKEA",
                :program => "IKEA Family",
                :country => "HU",
                :code    => "6275980421174879308",
                :format  => "QR",
                :color   => 0x0058A3,
                :bars    => ""
            },
            {
                :id      => "ikea-hr",
                :name    => "IKEA",
                :program => "IKEA Family",
                :country => "HR",
                :code    => "6275980477533322257",
                :format  => "QR",
                :color   => 0x0058A3,
                :bars    => ""
            },
            {
                :id      => "ikea-ro",
                :name    => "IKEA",
                :program => "IKEA Family",
                :country => "RO",
                :code    => "6275980464582382168",
                :format  => "QR",
                :color   => 0x0058A3,
                :bars    => ""
            },
            {
            {
                :id      => "mol-move-hu",
                :name    => "MOL",
                :program => "MOL Move",
                :country => "HU",
                :code    => "6369472231613426",
                :format  => "CODE128",
                :color   => 0x00585E,
                :bars    => "110100111001010011000010110010000100011101101100111010011011000110110010000101000101100011100100110111011110101100011101011"
            },
            {
                :id      => "ikea-us",
                :name    => "IKEA",
                :program => "IKEA Family",
                :country => "US",
                :code    => "6275980382390315636",
                :format  => "QR",
                :color   => 0x0058A3,
                :bars    => ""
            },
            {
                :id      => "kroger",
                :name    => "Kroger",
                :program => "Kroger Plus Card",
                :country => "US",
                :code    => "100000841105",
                :format  => "CODE128",
                :color   => 0x0056A8,
                :bars    => "11010011100110010001001101100110011011001100100111101001100010010010001001100110111001001100011101011"
            },
            {
                :id      => "barnes-noble-us",
                :name    => "Barnes & Noble",
                :program => "Barnes & Noble Rewards",
                :country => "US",
                :code    => "5583434172",
                :format  => "CODE128",
                :color   => 0x1D7D91,
                :bars    => "110100111001110100011010111100100101100011101100010001010011000010110111000101100011101011"
            },
            {
                :id      => "walgreens-us",
                :name    => "Walgreens",
                :program => "myWalgreens",
                :country => "US",
                :code    => "7122871960297",
                :format  => "CODE128",
                :color   => 0xE31837,
                :bars    => "110100111001001101000011001110100111100101001100101110011101111010111001100101011110111011101101110110010000101100011101011"
            },
            {
                :id      => "staples-us",
                :name    => "Staples",
                :program => "Easy Rewards",
                :country => "US",
                :code    => "2474783905",
                :format  => "CODE128",
                :color   => 0xCC0000,
                :bars    => "110100111001110100110010000110010110000101001101000100010001001100100001100101100011101011"
            },
            {
                :id      => "ace-hardware-us",
                :name    => "Ace Hardware",
                :program => "Ace Rewards",
                :country => "US",
                :code    => "00000000001808778569",
                :format  => "CODE128",
                :color   => 0xD0292B,
                :bars    => "1101001110011011001100110110011001101100110011011001100110110011001100111001010001100100111101110101001111001010110010000100001100101100011101011"
            },
            {
                :id      => "ikea-ca",
                :name    => "IKEA",
                :program => "IKEA Family",
                :country => "CA",
                :code    => "6275980397669039923",
                :format  => "QR",
                :color   => 0x0058A3,
                :bars    => ""
            },
            {
                :id      => "ikea-ie",
                :name    => "IKEA",
                :program => "IKEA Family",
                :country => "IE",
                :code    => "6275980453559419970",
                :format  => "QR",
                :color   => 0x0058A3,
                :bars    => ""
            },
            {
                :id      => "dunnes-stores",
                :name    => "Dunnes Stores",
                :program => "VALUEclub",
                :country => "IE",
                :code    => "6017890100234642717",
                :format  => "CODE128",
                :color   => 0x1A1A1A,
                :bars    => "110100111001110111101010011100110110110111101100110110011011001100111011011101011100011010110111000100110100001011110111011101101110100001001101100011101011"
            },
            {
                :id      => "supervalu",
                :name    => "SuperValu",
                :program => "Real Rewards",
                :country => "IE",
                :code    => "9826165504146180154",
                :format  => "CODE128",
                :color   => 0xE31837,
                :bars    => "110100111001111010001011100100110100111011001110100011010010001100100110011101100100001010100111100101110011001011110111011001001110111100010101100011101011"
            },
            {
                :id      => "lidl-ie",
                :name    => "Lidl Ireland",
                :program => "Lidl Plus",
                :country => "IE",
                :code    => "775300070951705450",
                :format  => "QR",
                :color   => 0x0050AA,
                :bars    => ""
            },
            {
                :id      => "boots-ie",
                :name    => "Boots Ireland",
                :program => "Advantage Card",
                :country => "IE",
                :code    => "633035700012201265537244",
                :format  => "CODE128",
                :color   => 0x05054B,
                :bars    => "11010011100101001100001101101100010001000110101100001001101100110010110011100110010011101011001110010010110000110111011101001100001010001101110111011110101100011101011"
            },
            {
                :id      => "holland-and-barrett-ie",
                :name    => "Holland & Barrett Ireland",
                :program => "Rewards for Life",
                :country => "IE",
                :code    => "2926002900576",
                :format  => "QR",
                :color   => 0x004F36,
                :bars    => ""
            },
            {
                :id      => "subway-ie",
                :name    => "Subway",
                :program => "Subway Rewards",
                :country => "IE",
                :code    => "1sIEc9Q||||",
                :format  => "QR",
                :color   => 0x008C15,
                :bars    => ""
            },
            {
                :id      => "billa-cz",
                :name    => "Billa",
                :program => "BILLA klub",
                :country => "CZ",
                :code    => "0400141859206",
                :format  => "EAN13",
                :color   => 0xFFD200,
                :bars    => "10101000110001101000110100110010100011001100101010100100010011101110100110110011100101010000101"
            },
            {
                :id      => "rossmann-cz",
                :name    => "Rossmann",
                :program => "ROSSMANN CLUB",
                :country => "CZ",
                :code    => "9991034572209",
                :format  => "CODE128",
                :color   => 0xE30613,
                :bars    => "1101001110011110110110100100110001011101100010011000010110010011101011110111011100101100111011000101100011101011"
            },
            {
                :id      => "billa-sk",
                :name    => "Billa",
                :program => "Billa Bonus",
                :country => "SK",
                :code    => "9940291487986",
                :format  => "CODE128",
                :color   => 0xFFD200,
                :bars    => "110100111001011101111011000101000111001100101001100111011110010100111101000101011110111011001110100111011110101100011101011"
            },
            {
                :id      => "coop-jednota",
                :name    => "COOP Jednota",
                :program => "Nákupná karta",
                :country => "SK",
                :code    => "9995901095686",
                :format  => "CODE128",
                :color   => 0xE30613,
                :bars    => "110100111001011101111010111101000110111101101100100010010111101000100001001101011110111011001110100100010111101100011101011"
            },
            {
                :id      => "teta-sk",
                :name    => "Teta",
                :program => "Teta klub",
                :country => "SK",
                :code    => "0501900439728",
                :format  => "CODE128",
                :color   => 0xE2007A,
                :bars    => "110100111001000100110011001101100110111101101001000110011010001000100110000101011110111011101001100101001100001100011101011"
            },
            {
                :id      => "benu-sk",
                :name    => "BENU",
                :program => "BENU karta",
                :country => "SK",
                :code    => "7700100256798",
                :format  => "CODE128",
                :color   => 0x007A33,
                :bars    => "110100111001111011101011011001100110010001001100110011011100010110100011110101011110111011101001100101100111001100011101011"
            },
            {
                :id      => "nay-sk",
                :name    => "NAY",
                :program => "NAY Extra",
                :country => "SK",
                :code    => "6188867855784517",
                :format  => "CODE128",
                :color   => 0x00509E,
                :bars    => "110100111001100100001011110010010111101001001100001010011101000110110000101001011101100010011100110101110001101100011101011"
            },
            {
                :id      => "slovnaft",
                :name    => "Slovnaft",
                :program => "Slovnaft Move",
                :country => "SK",
                :code    => "9703112214657896",
                :format  => "CODE128",
                :color   => 0xFFD100,
                :bars    => "110100111001111010100010010011000110001001001100111010010011001110100101100001100001010010111100010101100011101100011101011"
            },
            {
                :id      => "kaufland-sk",
                :name    => "Kaufland",
                :program => "Kaufland Card",
                :country => "SK",
                :code    => "6002110576153096",
                :format  => "CODE128",
                :color   => 0xE10915,
                :bars    => "110100111001110111101011001100110110001001001000100110011001010000101110011001101101100010111100010110011101001100011101011"
            },
            {
                :id      => "dracik-sk",
                :name    => "Dráčik",
                :program => "Dráčik karta",
                :country => "SK",
                :code    => "9940109067782",
                :format  => "CODE128",
                :color   => 0xE31E24,
                :bars    => "110100111001011101111011000101000110010001001101111011010000101100110000101001011110111011001110010111010001101100011101011"
            },
            {
                :id      => "gate-sk",
                :name    => "Gate",
                :program => "Gate karta",
                :country => "SK",
                :code    => "3332842440629",
                :format  => "CODE128",
                :color   => 0x111111,
                :bars    => "110100111001010001100011000110110100111101001110100110011000101000111100010101011110111011100101100100101100001100011101011"
            },
            {
                :id      => "kraj-sk",
                :name    => "Kraj",
                :program => "Kraj potraviny",
                :country => "SK",
                :code    => "7770200062797",
                :format  => "CODE128",
                :color   => 0x009444,
                :bars    => "110100111001111011101010110000100110010011101101100110011110001010100011110101011110111011101101110101000111101100011101011"
            },
            {
                :id      => "terno-sk",
                :name    => "Terno",
                :program => "Terno karta",
                :country => "SK",
                :code    => "7770100086435",
                :format  => "CODE128",
                :color   => 0xD62828,
                :bars    => "110100111001111011101010110000100110010001001101100110011110100100101100011101011110111011011100100111010110001100011101011"
            },
            {
                :id      => "plus-lekaren-sk",
                :name    => "PLUS Lekáreň",
                :program => "PLUS Lekáreň karta",
                :country => "SK",
                :code    => "8800000045375",
                :format  => "CODE128",
                :color   => 0x00A651,
                :bars    => "110100111001111001001011011001100110110011001101100110010111011000100011010001011110111011011100100100100001101100011101011"
            },
            {
                :id      => "chedraui-mx",
                :name    => "Chedraui",
                :program => "Monedero MiChedraui",
                :country => "MX",
                :code    => "6671912650639082",
                :format  => "CODE128",
                :color   => 0xE35205,
                :bars    => "110100111001001000011010011010000111101101101110010011011000101110101001100001101111011010010011110111001100101100011101011"
            }
        ];
    }
}
