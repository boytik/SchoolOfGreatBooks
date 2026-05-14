import SwiftUI

// Четырёхлучевая роза ветров — фирменный орнамент Modern Atlas.
// Используется в брендинге, на разделителях секций, на иконке таба «Главная».
struct CompassRose: Shape {
    func path(in rect: CGRect) -> Path {
        let c = CGPoint(x: rect.midX, y: rect.midY)
        let r = min(rect.width, rect.height) / 2
        let waist = r * 0.18

        var p = Path()
        // North
        p.move(to: CGPoint(x: c.x, y: c.y - r))
        p.addLine(to: CGPoint(x: c.x + waist, y: c.y - waist))
        // East
        p.addLine(to: CGPoint(x: c.x + r, y: c.y))
        p.addLine(to: CGPoint(x: c.x + waist, y: c.y + waist))
        // South
        p.addLine(to: CGPoint(x: c.x, y: c.y + r))
        p.addLine(to: CGPoint(x: c.x - waist, y: c.y + waist))
        // West
        p.addLine(to: CGPoint(x: c.x - r, y: c.y))
        p.addLine(to: CGPoint(x: c.x - waist, y: c.y - waist))
        p.closeSubpath()
        return p
    }
}

struct CompassRoseMark: View {
    var size: CGFloat = 18
    var color: Color = .ochre
    var body: some View {
        CompassRose()
            .fill(color)
            .frame(width: size, height: size)
            .accessibilityHidden(true)
    }
}

#Preview {
    HStack(spacing: 24) {
        CompassRoseMark(size: 16)
        CompassRoseMark(size: 22)
        CompassRoseMark(size: 36)
    }
    .padding()
    .background(Color.paper)
}
