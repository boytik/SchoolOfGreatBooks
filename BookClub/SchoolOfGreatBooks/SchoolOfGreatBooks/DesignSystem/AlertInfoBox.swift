import SwiftUI

// Apple Reader Rule 3.1.1 — визуальный приём для экрана «Это видео доступно
// участникам соответствующей программы». Atlas-blue левый рейл, info-фон,
// БЕЗ упоминания оплаты, цены, кнопок «купить».
// См. CLAUDE.md и DESIGN.md § Apple Reader Rule 3.1.1.
struct AlertInfoBox<Content: View>: View {
    @ViewBuilder var content: Content

    var body: some View {
        HStack(alignment: .top, spacing: 0) {
            Rectangle()
                .fill(Color.atlasBlue)
                .frame(width: 3)
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: Space.sm) {
                content
            }
            .padding(Space.md)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .background(Color.paperSurface)
        .clipShape(RoundedRectangle(cornerRadius: Radius.button))
        .overlay(
            RoundedRectangle(cornerRadius: Radius.button)
                .strokeBorder(Color.rule, lineWidth: Hairline.width)
        )
    }
}

#Preview {
    AlertInfoBox {
        Text("Это видео доступно участникам соответствующей программы")
            .font(Typography.body(15))
            .foregroundStyle(Color.ink)
    }
    .padding()
    .background(Color.paper)
}
