import CoreImage
import CoreImage.CIFilterBuiltins
import UIKit

/// Renders barcodes on-device. No network, no third-party code.
enum BarcodeRenderer {
    private static let context = CIContext()

    /// Returns a crisp black-on-white image, or nil if the code can't be encoded.
    static func image(for store: Store) -> UIImage? {
        if store.format == .ean13 || store.format == .itf {
            return linearImage(store.format == .ean13 ? ean13Bits(store.code) : itfBits(store.code))
        }
        guard let data = store.code.data(using: .ascii) else { return nil }
        let output: CIImage?
        switch store.format {
        case .code128:
            let f = CIFilter.code128BarcodeGenerator()
            f.message = data
            f.quietSpace = 10
            f.barcodeHeight = 60
            output = f.outputImage
        case .ean13, .itf:
            return nil
        case .qr:
            let f = CIFilter.qrCodeGenerator()
            f.message = data
            f.correctionLevel = "M"
            output = f.outputImage?.transformed(by: CGAffineTransform(translationX: 2, y: 2))
                .composited(over: CIImage(color: .white)
                    .cropped(to: CGRect(x: 0, y: 0,
                                        width: (f.outputImage?.extent.width ?? 0) + 4,
                                        height: (f.outputImage?.extent.height ?? 0) + 4)))
        }
        guard let ci = output, !ci.extent.isEmpty,
              let cg = context.createCGImage(ci, from: ci.extent) else { return nil }
        return UIImage(cgImage: cg)
    }

    private static func linearImage(_ bits: [Character]?) -> UIImage? {
        guard let bits = bits else { return nil }
        let quiet = 10
        let scale = 4
        let width = CGFloat((bits.count + quiet * 2) * scale)
        let size = CGSize(width: width, height: 240)
        return UIGraphicsImageRenderer(size: size).image { context in
            UIColor.white.setFill()
            context.fill(CGRect(origin: .zero, size: size))
            UIColor.black.setFill()
            for (index, bit) in bits.enumerated() where bit == "1" {
                context.fill(CGRect(x: CGFloat((index + quiet) * scale), y: 0, width: CGFloat(scale), height: size.height))
            }
        }
    }

    private static func ean13Bits(_ code: String) -> [Character]? {
        guard code.count == 13, code.allSatisfy { $0.isNumber } else { return nil }
        let digits = code.compactMap { Int(String($0)) }
        guard digits.count == 13 else { return nil }
        let check = (10 - (digits[0] + digits[2] + digits[4] + digits[6] + digits[8] + digits[10]
            + 3 * (digits[1] + digits[3] + digits[5] + digits[7] + digits[9] + digits[11])) % 10) % 10
        guard check == digits[12] else { return nil }

        let leftOdd = ["0001101", "0011001", "0010011", "0111101", "0100011", "0110001", "0101111", "0111011", "0110111", "0001011"]
        let leftEven = ["0100111", "0110011", "0011011", "0100001", "0011101", "0111001", "0000101", "0010001", "0001001", "0010111"]
        let right = ["1110010", "1100110", "1101100", "1000010", "1011100", "1001110", "1010000", "1000100", "1001000", "1110100"]
        let parity = ["111111", "110100", "110010", "110001", "101100", "100110", "100011", "101010", "101001", "100101"]

        var out = "101"
        for pos in 1...6 {
            let parityPattern = Array(parity[digits[0]])
            let table = parityPattern[pos - 1] == "1" ? leftOdd : leftEven
            out += table[digits[pos]]
        }
        out += "01010"
        for pos in 7...12 {
            out += right[digits[pos]]
        }
        out += "101"
        return Array(out)
    }

    private static func itfBits(_ code: String) -> [Character]? {
        guard code.count % 2 == 0, code.allSatisfy({ $0.isNumber }) else { return nil }
        let patterns = ["00110", "10001", "01001", "11000", "00101", "10100", "01100", "00011", "10010", "01010"]
        let digits = code.compactMap { Int(String($0)) }
        guard digits.count == code.count else { return nil }

        var out = "1010"
        for pair in stride(from: 0, to: digits.count, by: 2) {
            let bars = Array(patterns[digits[pair]])
            let spaces = Array(patterns[digits[pair + 1]])
            for index in 0..<5 {
                out += bars[index] == "1" ? "111" : "1"
                out += spaces[index] == "1" ? "000" : "0"
            }
        }
        out += "11101"
        return Array(out)
    }
}
