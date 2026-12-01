import CoreImage
import CoreImage.CIFilterBuiltins
import UIKit

/// Renders barcodes on-device with Core Image. No network, no third-party code.
enum BarcodeRenderer {
    private static let context = CIContext()

    /// Returns a crisp black-on-white image, or nil if the code can't be encoded.
    static func image(for store: Store) -> UIImage? {
        guard let data = store.code.data(using: .ascii) else { return nil }
        let output: CIImage?
        switch store.format {
        case .code128:
            let f = CIFilter.code128BarcodeGenerator()
            f.message = data
            f.quietSpace = 10
            f.barcodeHeight = 60
            output = f.outputImage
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
}
