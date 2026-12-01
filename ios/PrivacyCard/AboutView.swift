import SwiftUI

struct AboutView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    Text("PrivacyCard collects shareable loyalty card barcodes in one place, so you get member prices at the till without another sign-up form, another account or handing over your email address.")
                    Section("How it works") {
                        Text("Pick a supermarket, tap Full screen, and hold your phone under the scanner. Tell us whether it worked so other people know. Barcodes are drawn on your phone, so cards work offline.")
                    }
                    Section("Privacy") {
                        Text("No accounts and no tracking. To learn which cards to add and which ones stop working, the app anonymously sends what you type in search and your “worked / didn't work” answers. It sends nothing that identifies you or your phone. Everything else stays on your phone.")
                    }
                    Section("Not affiliated") {
                        Text("PrivacyCard is an independent project and is not affiliated with, endorsed by or sponsored by any of the retailers listed. Store and programme names belong to their owners.")
                    }
                    Link("Privacy policy", destination: URL(string: "https://privacycard.meertens.dev/privacy.html")!)
                        .underline()
                    Link("privacycard.meertens.dev", destination: URL(string: "https://privacycard.meertens.dev")!)
                        .underline()
                    Text("Made by Roland Meertens · Version \(Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "")")
                        .font(.footnote)
                        .foregroundStyle(Theme.muted)
                }
                .foregroundStyle(Theme.ink)
                .padding(20)
            }
            .background(Theme.paper.ignoresSafeArea())
            .navigationTitle("About")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}

private struct Section<Content: View>: View {
    let title: String
    @ViewBuilder let content: Content
    init(_ title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title).font(.headline)
            content
        }
    }
}
