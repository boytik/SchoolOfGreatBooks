import SwiftUI

// Pill-чип. Радиус 999pt. Спокойный (paper-deep) и активный (ochre).
struct Chip: View {
    enum Style { case quiet, accent }

    let label: String
    var style: Style = .quiet

    var body: some View {
        Text(label)
            .font(Typography.label(13))
            .foregroundStyle(foreground)
            .padding(.horizontal, Space.sm)
            .padding(.vertical, Space.xxs + 2)
            .background(
                Capsule().fill(background)
            )
            .overlay(
                Capsule().strokeBorder(border, lineWidth: Hairline.width)
            )
    }

    private var foreground: Color {
        switch style {
        case .quiet: return .inkMuted
        case .accent: return .ochreDeep
        }
    }
    private var background: Color {
        switch style {
        case .quiet: return .paperDeep
        case .accent: return .paperSurface
        }
    }
    private var border: Color {
        switch style {
        case .quiet: return .rule
        case .accent: return .ochre
        }
    }
}

#Preview {
    HStack {
        Chip(label: "Онлайн")
        Chip(label: "1 год", style: .accent)
        Chip(label: "Москва")
    }
    .padding()
    .background(Color.paper)
}
