// Loyalty card data, mirroring stores.js on the web app.
//
// "bars" is the pre-computed CODE128 module string (1 = bar, 0 = space).
// Regenerate via tools/gen_bars.py if you add a new entry. QR codes are
// stored without a bar pattern and shown as an unsupported placeholder.

module Stores {

    function all() {
        return [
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
                :bars    => "1101001110011010001000110110011001001100100010111100100101101110001110101100011001110100110100011101100011101011"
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
            }
        ];
    }
}
