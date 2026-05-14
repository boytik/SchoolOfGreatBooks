import SwiftUI

// Шрифтовая шкала Modern Atlas. Пока Fraunces / Source Serif 4 / IBM Plex Sans / IBM Plex Mono
// не подключены в Resources + Info.plist (UIAppFonts), используем системные fallback'и
// той же категории — serif для display/body, default для UI, monospaced для табличных чисел.
// Когда .otf/.ttf будут в проекте, поменять реализацию ниже без затрагивания вызовов.
enum Typography {

    // MARK: Display / Hero — Fraunces (variable, opsz)
    static func display(_ size: CGFloat = 40) -> Font {
        .system(size: size, weight: .semibold, design: .serif)
    }

    static func title(_ size: CGFloat = 24) -> Font {
        .system(size: size, weight: .semibold, design: .serif)
    }

    // MARK: Body / Reading — Source Serif 4
    static func body(_ size: CGFloat = 17) -> Font {
        .system(size: size, weight: .regular, design: .serif)
    }

    static func bodyItalic(_ size: CGFloat = 17) -> Font {
        .system(size: size, weight: .regular, design: .serif).italic()
    }

    // MARK: UI / Labels / Buttons — IBM Plex Sans (НЕ Inter)
    static func label(_ size: CGFloat = 14) -> Font {
        .system(size: size, weight: .medium, design: .default)
    }

    static func button(_ size: CGFloat = 16) -> Font {
        .system(size: size, weight: .semibold, design: .default)
    }

    // Eyebrow / section label: 11pt, uppercase, letter-spacing +0.18em (применяется через .tracking)
    static func eyebrow() -> Font {
        .system(size: 11, weight: .semibold, design: .default)
    }

    // MARK: Data / Tabular
    static func tabular(_ size: CGFloat = 14) -> Font {
        .system(size: size, weight: .medium, design: .default).monospacedDigit()
    }

    // MARK: Mono — IBM Plex Mono
    static func mono(_ size: CGFloat = 14) -> Font {
        .system(size: size, weight: .regular, design: .monospaced)
    }

    // Event date numerals — Fraunces 28pt as chapter number
    static func eventDay() -> Font {
        .system(size: 28, weight: .semibold, design: .serif)
    }
}
