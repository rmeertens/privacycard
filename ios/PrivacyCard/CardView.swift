import SwiftUI
import UIKit

struct CardView: View {
    let store: Store
    @State private var fullScreen = false
    @State private var copied = false

    var body: some View {
        let image = BarcodeRenderer.image(for: store)
        let fg: Color = Color.isLight(store.color) ? Theme.ink : .white

        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(store.name).font(.largeTitle.weight(.heavy))
                    Text("\(store.program) · \(store.country)")
                        .foregroundStyle(Theme.ink2)
                }

                // The card
                VStack(spacing: 14) {
                    HStack {
                        Text(store.program)
                        Spacer()
                        Text(store.countryCode)
                    }
                    .font(.system(.footnote, design: .monospaced).weight(.semibold))
                    .foregroundStyle(fg)

                    VStack(spacing: 10) {
                        BarcodeImage(image: image, isQR: store.isQR)
                            .frame(maxHeight: store.isQR ? 220 : 130)
                        Text(store.groupedCode)
                            .font(.system(.body, design: .monospaced))
                            .foregroundStyle(.black)
                            .textSelection(.enabled)
                    }
                    .padding(16)
                    .frame(maxWidth: .infinity)
                    .background(.white, in: RoundedRectangle(cornerRadius: 8))
                    .onTapGesture { fullScreen = true }
                    .accessibilityElement(children: .ignore)
                    .accessibilityAddTraits(.isButton)
                    .accessibilityLabel("\(store.codeWord), number \(store.code)")
                    .accessibilityHint("Shows it full screen")
                    .accessibilityIdentifier("barcode")
                }
                .padding(16)
                .background(Color(hex: store.color), in: RoundedRectangle(cornerRadius: 14))

                HStack(spacing: 12) {
                    Button {
                        fullScreen = true
                    } label: {
                        Label("Full screen", systemImage: "arrow.up.left.and.arrow.down.right")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    .accessibilityIdentifier("fullscreen")

                    Button {
                        UIPasteboard.general.string = store.code
                        copied = true
                        Task {
                            try? await Task.sleep(for: .seconds(1.5))
                            copied = false
                        }
                    } label: {
                        Label(copied ? "Copied" : "Copy number",
                              systemImage: copied ? "checkmark" : "doc.on.doc")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.bordered)
                    .accessibilityIdentifier("copy")
                }
                .controlSize(.large)

                VStack(alignment: .leading, spacing: 12) {
                    NoteRow(title: "Note", text: store.note)
                    NoteRow(title: "Tip", text: "Full screen turns your brightness up so the scanner reads the \(store.codeWord) first time.")
                }

                ReportBox(store: store)
            }
            .padding(20)
        }
        .background(Theme.paper.ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
        .fullScreenCover(isPresented: $fullScreen) {
            ScanView(store: store, image: image)
        }
    }
}

/// "Did this card work?" Sends one anonymous report per answer; tapping the other answer changes it.
struct ReportBox: View {
    let store: Store
    @State private var answer: Bool?

    private var key: String { "report.\(store.id)" }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("DID IT WORK AT THE TILL?")
                .font(.system(.caption, design: .monospaced).weight(.semibold))
                .foregroundStyle(Theme.muted)
            HStack(spacing: 12) {
                choice(true, "Worked", "hand.thumbsup")
                choice(false, "Didn't work", "hand.thumbsdown")
            }
            .controlSize(.large)
            if let answer {
                Text(answer ? "Thanks for letting us know!"
                            : "Thanks. We'll look into this card.")
                    .font(.footnote)
                    .foregroundStyle(Theme.ink2)
                    .accessibilityIdentifier("report-thanks")
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Theme.paper2, in: RoundedRectangle(cornerRadius: 12))
        .onAppear { answer = UserDefaults.standard.object(forKey: key) as? Bool }
    }

    private func choice(_ worked: Bool, _ title: String, _ icon: String) -> some View {
        let selected = answer == worked
        return Button {
            guard answer != worked else { return }
            answer = worked
            UserDefaults.standard.set(worked, forKey: key)
            Feedback.report(storeId: store.id, worked: worked)
        } label: {
            Label(title, systemImage: selected ? icon + ".fill" : icon)
                .frame(maxWidth: .infinity)
        }
        .buttonStyle(.bordered)
        .tint(selected ? (worked ? .green : Theme.mark) : Theme.ink)
        .accessibilityIdentifier(worked ? "report-worked" : "report-failed")
        .accessibilityAddTraits(selected ? .isSelected : [])
    }
}

private struct NoteRow: View {
    let title: String
    let text: String
    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title.uppercased())
                .font(.system(.caption, design: .monospaced).weight(.semibold))
                .foregroundStyle(Theme.muted)
            Text(text).foregroundStyle(Theme.ink)
        }
    }
}

/// Nearest-neighbour scaled so bars stay razor sharp at any size.
struct BarcodeImage: View {
    let image: UIImage?
    let isQR: Bool
    var body: some View {
        if let image {
            Image(uiImage: image)
                .interpolation(.none)
                .resizable()
                .aspectRatio(contentMode: .fit)
        } else {
            Text("Could not draw this \(isQR ? "QR code" : "barcode").")
                .foregroundStyle(Theme.mark)
        }
    }
}

/// White, max-brightness view to hold under the till scanner.
struct ScanView: View {
    let store: Store
    let image: UIImage?
    @Environment(\.dismiss) private var dismiss
    @State private var rotated = false
    @State private var savedBrightness: CGFloat?

    var body: some View {
        GeometryReader { geo in
            let long = max(geo.size.width, geo.size.height)
            let short = min(geo.size.width, geo.size.height)
            ZStack {
                Color.white.ignoresSafeArea()
                VStack(spacing: 16) {
                    BarcodeImage(image: image, isQR: store.isQR)
                        .frame(maxWidth: rotated ? long * 0.9 : short * 0.92,
                               maxHeight: store.isQR ? short * 0.8 : (rotated ? short * 0.5 : 200))
                    Text(store.groupedCode)
                        .font(.system(.title2, design: .monospaced))
                        .foregroundStyle(.black)
                }
                .rotationEffect(.degrees(rotated ? 90 : 0))
                .onTapGesture { withAnimation(.snappy) { rotated.toggle() } }
                .accessibilityElement(children: .ignore)
                .accessibilityAddTraits(.isButton)
                .accessibilityLabel("\(store.codeWord), number \(store.code)")
                .accessibilityHint("Rotates the code")
                .accessibilityIdentifier("scan-code")

                VStack {
                    Spacer()
                    Text("Tap the code to rotate · tap Done to close")
                        .font(.footnote)
                        .foregroundStyle(.gray)
                }
                .padding(.bottom, 8)
            }
            .frame(width: geo.size.width, height: geo.size.height)
        }
        .overlay(alignment: .topTrailing) {
            Button("Done") { dismiss() }
                .buttonStyle(.bordered)
                .tint(.black)
                .padding()
                .accessibilityIdentifier("done")
        }
        .statusBarHidden()
        .persistentSystemOverlays(.hidden)
        .onAppear {
            guard let screen = Self.screen else { return }
            savedBrightness = screen.brightness
            screen.brightness = 1.0
            UIApplication.shared.isIdleTimerDisabled = true
        }
        .onDisappear {
            if let savedBrightness { Self.screen?.brightness = savedBrightness }
            UIApplication.shared.isIdleTimerDisabled = false
        }
    }

    private static var screen: UIScreen? {
        UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .first { $0.activationState == .foregroundActive }?.screen
    }
}
