import SwiftUI

/// The website's "paper, ink and plastic cards" palette.
enum Theme {
    static let paper = Color(hex: "#f2eee5")
    static let paper2 = Color(hex: "#e9e3d6")
    static let ink = Color(hex: "#1a1813")
    static let ink2 = Color(hex: "#4a463d")
    static let muted = Color(hex: "#7a7466")
    static let rule = Color(hex: "#d6cfbf")
    static let mark = Color(hex: "#e4572e")
}

extension Color {
    init(hex: String) {
        let (r, g, b) = Color.rgb(hex)
        self.init(red: r, green: g, blue: b)
    }

    /// True when dark text reads better than white on this colour (same rule as the website).
    static func isLight(_ hex: String) -> Bool {
        let (r, g, b) = rgb(hex)
        func lin(_ v: Double) -> Double { v <= 0.03928 ? v / 12.92 : pow((v + 0.055) / 1.055, 2.4) }
        return 0.2126 * lin(r) + 0.7152 * lin(g) + 0.0722 * lin(b) > 0.3
    }

    private static func rgb(_ hex: String) -> (Double, Double, Double) {
        let s = hex.trimmingCharacters(in: CharacterSet(charactersIn: "#"))
        guard s.count == 6, let n = UInt32(s, radix: 16) else { return (0.2, 0.2, 0.2) }
        return (Double((n >> 16) & 0xff) / 255, Double((n >> 8) & 0xff) / 255, Double(n & 0xff) / 255)
    }
}
