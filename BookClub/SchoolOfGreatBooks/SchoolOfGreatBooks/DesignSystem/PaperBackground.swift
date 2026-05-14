import SwiftUI

// Фоновая текстура «бумага по лампе». Когда подключим SVG-шум 2-3% opacity (Resources/PaperGrain.png),
// заменим на ZStack с .blendMode(.multiply). Пока — чистый paper-цвет.
struct PaperBackground: View {
    var body: some View {
        Color.paper.ignoresSafeArea()
    }
}

extension View {
    func paperBackground() -> some View {
        background(PaperBackground())
    }
}
