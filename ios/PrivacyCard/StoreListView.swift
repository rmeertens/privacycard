import SwiftUI

struct StoreListView: View {
    @State private var stores: [Store] = []
    @State private var loadError: String?
    @State private var query = ""
    @State private var showAbout = false
    @State private var lastSentQuery = ""

    private var sections: [(country: String, stores: [Store])] {
        StoreCatalog.grouped(stores.filter { $0.matches(query) })
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 28) {
                    if let loadError {
                        Text("Could not load cards: \(loadError)")
                            .foregroundStyle(Theme.mark)
                    } else if sections.isEmpty && !stores.isEmpty {
                        Text("No card matches “\(query)” yet." + (Feedback.isEnabled ? " We've noted your search so we know which cards to add." : ""))
                            .foregroundStyle(Theme.muted)
                            .multilineTextAlignment(.center)
                            .frame(maxWidth: .infinity)
                            .padding(.top, 40)
                            .accessibilityIdentifier("no-match")
                    }
                    ForEach(sections, id: \.country) { section in
                        VStack(alignment: .leading, spacing: 12) {
                            Text(section.country.uppercased())
                                .font(.system(.caption, design: .monospaced).weight(.semibold))
                                .foregroundStyle(Theme.muted)
                                .accessibilityAddTraits(.isHeader)
                            ForEach(section.stores) { store in
                                NavigationLink(value: store) {
                                    StoreTile(store: store)
                                }
                                .buttonStyle(.plain)
                                .accessibilityIdentifier("store-\(store.id)")
                            }
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 12)
            }
            .background(Theme.paper.ignoresSafeArea())
            .navigationTitle("PrivacyCard")
            .searchable(text: $query, placement: .navigationBarDrawer(displayMode: .always), prompt: "Search shops or cards")
            .navigationDestination(for: Store.self) { CardView(store: $0) }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button { showAbout = true } label: {
                        Image(systemName: "info.circle")
                    }
                    .accessibilityLabel("About")
                }
            }
            .sheet(isPresented: $showAbout) { AboutView() }
        }
        .task(id: query) {
            // Report what people look for once they pause typing, so we know which cards to add.
            let q = query.trimmingCharacters(in: .whitespacesAndNewlines)
            guard q.count >= 2, q != lastSentQuery else { return }
            try? await Task.sleep(for: .seconds(1.5))
            guard !Task.isCancelled else { return }
            lastSentQuery = q
            Feedback.search(q)
        }
        .task {
            guard stores.isEmpty else { return }
            do { stores = try StoreCatalog.loadBundled() }
            catch { loadError = String(describing: error) }
        }
    }
}

/// A plastic-card-looking row in the store's brand colour.
struct StoreTile: View {
    let store: Store

    var body: some View {
        let fg: Color = Color.isLight(store.color) ? Theme.ink : .white
        HStack(alignment: .center, spacing: 14) {
            VStack(alignment: .leading, spacing: 4) {
                Text(store.name)
                    .font(.title3.weight(.bold))
                Text(store.program)
                    .font(.subheadline)
                    .opacity(0.85)
            }
            Spacer()
            VStack(alignment: .trailing, spacing: 4) {
                Text(store.countryCode)
                    .font(.system(.caption, design: .monospaced).weight(.semibold))
                Image(systemName: store.isQR ? "qrcode" : "barcode")
                    .font(.title2)
            }
        }
        .foregroundStyle(fg)
        .padding(18)
        .frame(maxWidth: .infinity, minHeight: 92)
        .background(Color(hex: store.color), in: RoundedRectangle(cornerRadius: 12))
        .contentShape(RoundedRectangle(cornerRadius: 12))
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(store.name) \(store.program), \(store.country)")
    }
}

#Preview { StoreListView() }
