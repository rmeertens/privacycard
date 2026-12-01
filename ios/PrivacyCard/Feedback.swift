import Foundation

/// Sends anonymous searches and "did this card work?" reports to the PrivacyCard backend.
/// No device identifiers are sent. Failures are ignored; the app works the same offline.
enum Feedback {
    /// Set in Info.plist (`PCFeedbackURL`). Empty means feedback is off.
    static let endpoint: URL? = {
        guard let s = Bundle.main.object(forInfoDictionaryKey: "PCFeedbackURL") as? String,
              !s.isEmpty, let url = URL(string: s), url.scheme == "https" else { return nil }
        return url
    }()

    /// Off under unit and UI tests so they never write to the real database.
    static var isEnabled: Bool {
        let env = ProcessInfo.processInfo
        return endpoint != nil
            && env.environment["XCTestConfigurationFilePath"] == nil
            && !env.arguments.contains("-PCDisableFeedback")
    }

    static func search(_ query: String) {
        send(["type": "search", "query": query])
    }

    static func report(storeId: String, worked: Bool) {
        send(["type": "report", "storeId": storeId, "worked": worked])
    }

    /// The JSON body for an event; separate so tests can check it without the network.
    static func body(_ fields: [String: Any]) -> Data? {
        var payload = fields
        if let v = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String {
            payload["appVersion"] = v
        }
        return try? JSONSerialization.data(withJSONObject: payload)
    }

    private static let session: URLSession = {
        let c = URLSessionConfiguration.ephemeral // no cookies or cache
        c.timeoutIntervalForRequest = 10
        return URLSession(configuration: c)
    }()

    private static func send(_ fields: [String: Any]) {
        guard isEnabled, let endpoint, let data = body(fields) else { return }
        var req = URLRequest(url: endpoint)
        req.httpMethod = "POST"
        req.setValue("application/json", forHTTPHeaderField: "Content-Type")
        req.httpBody = data
        session.dataTask(with: req).resume()
    }
}
