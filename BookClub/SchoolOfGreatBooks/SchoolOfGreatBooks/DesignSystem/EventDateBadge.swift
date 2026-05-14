import SwiftUI

// День + месяц в стиле «номер главы / map legend».
// День — Fraunces 28pt; месяц — IBM Plex Sans uppercase 11pt.
struct EventDateBadge: View {
    let day: Int
    let monthAbbr: String   // «мая», «окт», и т.п.

    var body: some View {
        VStack(spacing: 2) {
            Text("\(day)")
                .font(Typography.eventDay())
                .foregroundStyle(Color.ink)
            Text(monthAbbr.uppercased())
                .font(Typography.eyebrow())
                .tracking(2.0)
                .foregroundStyle(Color.inkMuted)
        }
        .padding(.vertical, Space.xs)
        .padding(.horizontal, Space.sm)
        .frame(minWidth: 64)
        .background(
            RoundedRectangle(cornerRadius: Radius.button)
                .fill(Color.paperDeep)
        )
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(day) \(monthAbbr)")
    }
}

#Preview {
    HStack(spacing: Space.md) {
        EventDateBadge(day: 14, monthAbbr: "мая")
        EventDateBadge(day: 28, monthAbbr: "окт")
    }
    .padding()
    .background(Color.paper)
}
