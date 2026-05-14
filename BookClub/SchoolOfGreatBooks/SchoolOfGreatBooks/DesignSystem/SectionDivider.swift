import SwiftUI

// Картушный разделитель: hairline ↔ роза ветров ↔ hairline.
// Используется между секциями editorial-страниц.
struct SectionDivider: View {
    var body: some View {
        HStack(spacing: Space.sm) {
            ruleLine
            CompassRoseMark(size: 12, color: .ochre)
            ruleLine
        }
        .padding(.vertical, Space.md)
        .accessibilityHidden(true)
    }

    private var ruleLine: some View {
        Rectangle()
            .fill(Color.rule)
            .frame(height: Hairline.width)
    }
}

// Hairline-разделитель без орнамента (внутри карточек, между ячейками).
struct HairlineRule: View {
    var body: some View {
        Rectangle()
            .fill(Color.rule)
            .frame(height: Hairline.width)
            .accessibilityHidden(true)
    }
}

#Preview {
    VStack {
        SectionDivider()
        Text("Секция").font(Typography.title())
        HairlineRule()
    }
    .padding()
    .background(Color.paper)
}
