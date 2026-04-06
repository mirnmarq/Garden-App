import SwiftUI

struct GreenhouseIllustration: View {
    var body: some View {
        ZStack {
            // Base
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(Color(hex: "#A68F73").opacity(0.45))
                .frame(width: 230, height: 16)
                .offset(y: 148)

            // Marco exterior
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(Color(hex: "#9B846A"), lineWidth: 10)
                .frame(width: 190, height: 260)

            // División central
            Rectangle()
                .fill(Color(hex: "#9B846A"))
                .frame(width: 10, height: 260)

            // Techo
            RoofShape()
                .fill(Color(hex: "#DDE8D7").opacity(0.7))
                .overlay(
                    RoofShape().stroke(Color(hex: "#9B846A"), lineWidth: 6)
                )
                .frame(width: 206, height: 64)
                .offset(y: -155)

            // Paneles “cristal”
            VStack(spacing: 14) {
                HStack(spacing: 14) {
                    GlassPanel(icon: .leftTop)
                    GlassPanel(icon: .rightTop)
                }
                HStack(spacing: 14) {
                    GlassPanel(icon: .leftBottom)
                    GlassPanel(icon: .rightBottom)
                }
            }
            .frame(width: 170, height: 230)

            // “Manija”
            Circle()
                .fill(Color(hex: "#D0A84B"))
                .frame(width: 10, height: 10)
                .offset(x: -6, y: 18)
        }
    }
}

private struct GlassPanel: View {
    enum Icon {
        case leftTop, rightTop, leftBottom, rightBottom
    }
    let icon: Icon

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(Color(hex: "#E5EFE0").opacity(0.85))
                .overlay(
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .stroke(Color(hex: "#C9D7C4").opacity(0.9), lineWidth: 2)
                )

            // mini plantitas
            Group {
                switch icon {
                case .leftTop:
                    TinyPlant(color: "#A7BFA0")
                case .rightTop:
                    TinyPlant(color: "#D9A56B")
                case .leftBottom:
                    TinyPlant(color: "#98B893")
                case .rightBottom:
                    TinyPlant(color: "#D9C78A")
                }
            }
            .scaleEffect(0.95)
        }
        .frame(width: 76, height: 104)
    }
}

private struct TinyPlant: View {
    let color: String
    var body: some View {
        VStack(spacing: 6) {
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .fill(Color(hex: color).opacity(0.35))
                .frame(width: 28, height: 28)
                .overlay(
                    Image(systemName: "leaf.fill")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundStyle(Color(hex: color))
                )
            RoundedRectangle(cornerRadius: 2, style: .continuous)
                .fill(Color(hex: color).opacity(0.45))
                .frame(width: 4, height: 24)
        }
        .offset(y: 6)
    }
}

private struct RoofShape: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        let top = CGPoint(x: rect.midX, y: rect.minY)
        let left = CGPoint(x: rect.minX, y: rect.maxY)
        let right = CGPoint(x: rect.maxX, y: rect.maxY)
        p.move(to: left)
        p.addLine(to: top)
        p.addLine(to: right)
        p.closeSubpath()
        return p
    }
}
