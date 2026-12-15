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
