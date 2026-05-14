import SwiftUI

// Primary CTA: ochre заливка, ink-on-ochre текст. Радиус 10pt, БЕЗ градиентов и теней.
struct PrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(Typography.button())
            .foregroundStyle(Color.paper)
            .padding(.horizontal, Space.lg)
            .padding(.vertical, Space.sm + 2)
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: Radius.button)
                    .fill(configuration.isPressed ? Color.ochreDeep : Color.ochre)
            )
            .contentShape(Rectangle())
            .opacity(configuration.isPressed ? 0.92 : 1)
    }
}

// Secondary: paper-surface фон, ink текст, hairline-граница.
struct SecondaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(Typography.button())
            .foregroundStyle(Color.ink)
            .padding(.horizontal, Space.lg)
            .padding(.vertical, Space.sm + 2)
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: Radius.button)
                    .fill(configuration.isPressed ? Color.paperDeep : Color.paperSurface)
            )
            .overlay(
                RoundedRectangle(cornerRadius: Radius.button)
                    .strokeBorder(Color.rule, lineWidth: Hairline.width)
            )
            .contentShape(Rectangle())
    }
}

// Tertiary / link: только текст ochre, без фона.
struct TertiaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(Typography.button(15))
            .foregroundStyle(configuration.isPressed ? Color.ochreDeep : Color.ochre)
            .padding(.horizontal, Space.sm)
            .padding(.vertical, Space.xs)
            .contentShape(Rectangle())
    }
}

extension ButtonStyle where Self == PrimaryButtonStyle {
    static var primaryAtlas: PrimaryButtonStyle { .init() }
}
extension ButtonStyle where Self == SecondaryButtonStyle {
    static var secondaryAtlas: SecondaryButtonStyle { .init() }
}
extension ButtonStyle where Self == TertiaryButtonStyle {
    static var tertiaryAtlas: TertiaryButtonStyle { .init() }
}

#Preview {
    VStack(spacing: Space.md) {
        Button("Записаться на встречу") {}.buttonStyle(.primaryAtlas)
        Button("Войти через Apple") {}.buttonStyle(.secondaryAtlas)
        Button("Подробнее") {}.buttonStyle(.tertiaryAtlas)
    }
    .padding()
    .background(Color.paper)
}
