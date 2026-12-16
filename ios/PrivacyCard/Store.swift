import Foundation
import JavaScriptCore

/// One loyalty card, mirroring an entry in the website's `stores.js`.
struct Store: Identifiable, Hashable, Decodable {
    enum Format: String, Decodable {
        case code128 = "CODE128"
        case ean13 = "EAN13"
        case itf = "ITF"
        case qr = "QR"
    }

    let id: String
    let name: String
    let program: String
    let country: String
    let emoji: String
    let color: String
    let code: String
    let format: Format
    let note: String

    var isQR: Bool { format == .qr }
    var codeWord: String { isQR ? "QR code" : "barcode" }

    var countries: [String] {
        country.split(separator: "/")
            .map { $0.trimmingCharacters(in: .whitespaces) }
            .filter { !$0.isEmpty }
    }

    /// First listed country is used for grouping, same as the website.
    var primaryCountry: String { countries.first ?? "Elsewhere" }

    var countryCode: String {
        countries.map { Store.countryCodes[$0] ?? String($0.prefix(2)).uppercased() }
            .joined(separator: "·")
    }

    /// "2623068685576" -> "2623 0686 8557 6", easier to read out or type in.
    var groupedCode: String {
        var out = ""
        for (i, ch) in code.enumerated() {
            if i > 0 && i % 4 == 0 { out.append(" ") }
            out.append(ch)
        }
        return out
    }

    func matches(_ query: String) -> Bool {
        let q = query.trimmingCharacters(in: .whitespaces)
        guard !q.isEmpty else { return true }
        return [name, program, country].contains { $0.localizedCaseInsensitiveContains(q) }
    }

    private static let countryCodes = [
        "United Kingdom": "UK", "Netherlands": "NL", "Belgium": "BE",
        "Germany": "DE", "France": "FR", "Ireland": "IE", "Spain": "ES", "Italy": "IT",
    ]
}

enum StoreCatalog {
    enum LoadError: Error { case missingFile, noStores, badData(String) }

    /// Parses the same `stores.js` the website ships, so there is one source of truth.
    static func parse(javaScript source: String) throws -> [Store] {
        guard let ctx = JSContext() else { throw LoadError.noStores }
        ctx.evaluateScript("var window = this;")
        ctx.evaluateScript(source)
        if let ex = ctx.exception { throw LoadError.badData(ex.toString()) }
        guard let json = ctx.evaluateScript("JSON.stringify(window.STORES || [])")?.toString(),
              let data = json.data(using: .utf8) else { throw LoadError.noStores }
        let stores = try JSONDecoder().decode([Store].self, from: data)
        if stores.isEmpty { throw LoadError.noStores }
        return stores
    }

    static func loadBundled(_ bundle: Bundle = .main) throws -> [Store] {
        guard let url = bundle.url(forResource: "stores", withExtension: "js") else {
            throw LoadError.missingFile
        }
        return try parse(javaScript: String(contentsOf: url, encoding: .utf8))
    }

    /// Countries in first-seen order, each with its stores.
    static func grouped(_ stores: [Store]) -> [(country: String, stores: [Store])] {
        var order: [String] = []
        var byCountry: [String: [Store]] = [:]
        for s in stores {
            if byCountry[s.primaryCountry] == nil { order.append(s.primaryCountry) }
            byCountry[s.primaryCountry, default: []].append(s)
        }
        return order.map { ($0, byCountry[$0]!) }
    }
}
