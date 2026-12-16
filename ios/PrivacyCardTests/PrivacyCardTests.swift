import XCTest
import SwiftUI
import Vision
@testable import PrivacyCard

final class PrivacyCardTests: XCTestCase {
    func testBundledStoresLoad() throws {
        let stores = try StoreCatalog.loadBundled()
        XCTAssertFalse(stores.isEmpty)
        XCTAssertEqual(Set(stores.map(\.id)).count, stores.count, "store ids must be unique")
    }

    func testEveryBarcodeRenders() throws {
        for store in try StoreCatalog.loadBundled() {
            let image = BarcodeRenderer.image(for: store)
            XCTAssertNotNil(image, "\(store.id) failed to render")
            XCTAssertGreaterThan(image?.size.width ?? 0, 20, store.id)
        }
    }

    /// Reads each rendered code back with Vision, like a till scanner would.
    func testEveryBarcodeScansBackToItsNumber() throws {
        for store in try StoreCatalog.loadBundled() {
            let image = try XCTUnwrap(BarcodeRenderer.image(for: store)?.cgImage, store.id)
            // Upscale with nearest-neighbour so Vision sees crisp modules, as on screen.
            let scale = store.isQR ? 8 : 4
            let w = image.width * scale, h = image.height * scale
            let ctx = try XCTUnwrap(CGContext(data: nil, width: w, height: h, bitsPerComponent: 8, bytesPerRow: 0,
                                              space: CGColorSpaceCreateDeviceGray(),
                                              bitmapInfo: CGImageAlphaInfo.none.rawValue))
            ctx.interpolationQuality = .none
            ctx.draw(image, in: CGRect(x: 0, y: 0, width: w, height: h))
            let big = try XCTUnwrap(ctx.makeImage())

            let request = VNDetectBarcodesRequest()
            #if targetEnvironment(simulator)
            request.revision = VNDetectBarcodesRequestRevision1 // the ML revisions need real hardware
            #endif
            switch store.format {
            case .qr: request.symbologies = [.qr]
            case .ean13: request.symbologies = [.ean13]
            case .itf: request.symbologies = [.i2of5]
            case .code128: request.symbologies = [.code128]
            }
            try VNImageRequestHandler(cgImage: big).perform([request])
            let payloads = (request.results ?? []).compactMap(\.payloadStringValue)
            XCTAssertTrue(payloads.contains(store.code), "\(store.id): decoded \(payloads)")
        }
    }

    func testEveryColourIsValidHex() throws {
        for store in try StoreCatalog.loadBundled() {
            XCTAssertNotNil(store.color.range(of: "^#[0-9a-fA-F]{6}$", options: .regularExpression), store.id)
        }
    }

    func testGroupingKeepsFirstSeenOrder() throws {
        let js = """
        window.STORES = [
          {id:"a",name:"A",program:"P",country:"Netherlands / Belgium",emoji:"",color:"#000000",code:"1",format:"CODE128",note:""},
          {id:"b",name:"B",program:"P",country:"United Kingdom",emoji:"",color:"#ffffff",code:"2",format:"QR",note:""},
          {id:"c",name:"C",program:"P",country:"Netherlands",emoji:"",color:"#FCD200",code:"3",format:"CODE128",note:""}
        ];
        """
        let stores = try StoreCatalog.parse(javaScript: js)
        let groups = StoreCatalog.grouped(stores)
        XCTAssertEqual(groups.map(\.country), ["Netherlands", "United Kingdom"])
        XCTAssertEqual(groups[0].stores.map(\.id), ["a", "c"])
        XCTAssertEqual(stores[0].countryCode, "NL·BE")
    }

    func testHelpers() {
        let s = Store(id: "x", name: "Albert Heijn", program: "Bonuskaart", country: "Netherlands",
                      emoji: "", color: "#FCD200", code: "2623068685576", format: .code128, note: "")
        XCTAssertEqual(s.groupedCode, "2623 0686 8557 6")
        XCTAssertTrue(s.matches("bonus"))
        XCTAssertTrue(s.matches("  "))
        XCTAssertFalse(s.matches("tesco"))
        XCTAssertTrue(Color.isLight("#FCD200"))
        XCTAssertFalse(Color.isLight("#05054B"))
    }

    func testBadJavaScriptThrows() {
        XCTAssertThrowsError(try StoreCatalog.parse(javaScript: "window.STORES = [;"))
        XCTAssertThrowsError(try StoreCatalog.parse(javaScript: "window.STORES = [];"))
    }

    func testFeedbackIsOffUnderTests() {
        XCTAssertFalse(Feedback.isEnabled)
    }

    func testFeedbackBodies() throws {
        let search = try XCTUnwrap(Feedback.body(["type": "search", "query": "lidl"]))
        let s = try XCTUnwrap(JSONSerialization.jsonObject(with: search) as? [String: Any])
        XCTAssertEqual(s["type"] as? String, "search")
        XCTAssertEqual(s["query"] as? String, "lidl")
        XCTAssertNotNil(s["appVersion"])
        XCTAssertEqual(Set(s.keys), ["type", "query", "appVersion"], "nothing identifying is added")

        let report = try XCTUnwrap(Feedback.body(["type": "report", "storeId": "tesco", "worked": false]))
        let r = try XCTUnwrap(JSONSerialization.jsonObject(with: report) as? [String: Any])
        XCTAssertEqual(r["worked"] as? Bool, false)
    }
}
