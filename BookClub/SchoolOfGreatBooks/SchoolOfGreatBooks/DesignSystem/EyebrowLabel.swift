import SwiftUI

// Section eyebrow: 11pt IBM Plex Sans uppercase, letter-spacing +0.18em, ink-muted.
struct EyebrowLabel: View {
    let text: String

    var body: some View {
        Text(text.uppercased())
            .font(Typography.eyebrow())
            .tracking(2.0)
            .foregroundStyle(Color.inkMuted)
            .accessibilityLabel(text)
    }
}

#Preview {
    EyebrowLabel(text: "Программа клуба")
        .padding()
        .background(Color.paper)
}
