import SwiftUI

// Картушная карточка: paper-surface фон, 1px hairline-граница, без теней.
// Радиус 14pt по DESIGN.md.
struct CartoucheCard<Content: View>: View {
    @ViewBuilder var content: Content

    var body: some View {
        content
            .padding(Space.md)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: Radius.card)
                    .fill(Color.paperSurface)
            )
            .overlay(
                RoundedRectangle(cornerRadius: Radius.card)
                    .strokeBorder(Color.rule, lineWidth: Hairline.width)
            )
    }
}

#Preview {
    VStack(spacing: Space.md) {
        CartoucheCard {
            VStack(alignment: .leading, spacing: Space.xs) {
                EyebrowLabel(text: "1 год")
                Text("Платон. Государство")
                    .font(Typography.title())
                    .foregroundStyle(Color.ink)
                Text("Чтение по 30 страниц в неделю, мини-лекции, разговоры в малой группе.")
                    .font(Typography.body(15))
                    .foregroundStyle(Color.inkMuted)
            }
        }
    }
    .padding()
    .background(Color.paper)
}
