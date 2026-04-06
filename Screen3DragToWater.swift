import SwiftUI

struct Screen3DragToWater: View {
    let onComplete: () -> Void

    @State private var watered = [false, false, false]

    //  evita que onComplete se dispare más de una vez
    @State private var didComplete = false

    // Nube
    @State private var cloudPos: CGPoint = .init(x: 0.5, y: 0.08)
    @State private var dragStart: CGPoint?

    var body: some View {
        ZStack {
            Color(hex: "#F6F0E3").ignoresSafeArea()

            CardContainer {
                VStack(spacing: 0) {
                    Spacer().frame(height: 18)

                    TopMarksGreen()
                        .padding(.top, 6)

                    Spacer().frame(height: 18)

                    Text("Level 2: Drag & Drop")
                        .font(.system(size: 36, weight: .heavy))
                        .foregroundStyle(Color(hex: "#2F3F2C"))
                        .multilineTextAlignment(.center)

                    Text("Hold and slide the cloud\nover the pots")
                        .font(.system(size: 22, weight: .semibold))
                        .foregroundStyle(Color(hex: "#7EA356"))
                        .multilineTextAlignment(.center)
                        .padding(.top, 6)

                    Spacer().frame(height: 14)

                    GeometryReader { geo in
                        ZStack {
                            // Línea punteada central
                            DottedGuideLine()
                                .stroke(style: StrokeStyle(lineWidth: 4, lineCap: .round, dash: [6, 10]))
                                .foregroundStyle(Color(hex: "#7EA356").opacity(0.35))
                                .padding(.top, 55)
                                .padding(.bottom, 50)

                            // Macetas
                            VStack(spacing: 34) {
                                ForEach(0..<3, id: \.self) { i in
                                    PotShelfRow(isWatered: watered[i])
                                }
                            }
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .padding(.top, 20)

                            // Nube deslizable
                            CloudWithRain(isRaining: true)
                                .frame(width: 160, height: 95)
                                .position(x: geo.size.width * cloudPos.x,
                                          y: geo.size.height * cloudPos.y)
                                .gesture(
                                    DragGesture()
                                        .onChanged { value in
                                            if dragStart == nil { dragStart = cloudPos }

                                            let start = dragStart ?? cloudPos
                                            let dx = value.translation.width / geo.size.width
                                            let dy = value.translation.height / geo.size.height

                                            cloudPos = CGPoint(
                                                x: clamp(start.x + dx, 0.15, 0.85),
                                                y: clamp(start.y + dy, 0.12, 0.88)
                                            )

                                            updateWatering(in: geo.size)  //  aquí se evalúa
                                        }
                                        .onEnded { _ in
                                            dragStart = nil
                                        }
                                )
                                .animation(.easeOut(duration: 0.08), value: cloudPos)

                            // Indicador manita
                            DragHintBubble()
                                .position(x: geo.size.width * (cloudPos.x + 0.18),
                                          y: geo.size.height * (cloudPos.y + 0.02))
                                .opacity((watered.allSatisfy({ $0 }) || didComplete) ? 0 : 1)
                        }
                    }
                    .padding(.horizontal, 14)
                    .padding(.bottom, 18)
                }
                .padding(.horizontal, 22)
                .padding(.bottom, 10)
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 16)
        }
    }

    // MARK: - Logica ( nube - macetas)
    private func updateWatering(in size: CGSize) {
        // Centros aproximados de cada maceta
        let centers: [CGPoint] = [
            CGPoint(x: size.width * 0.5, y: size.height * 0.34),
            CGPoint(x: size.width * 0.5, y: size.height * 0.57),
            CGPoint(x: size.width * 0.5, y: size.height * 0.80)
        ]

        let cloudCenter = CGPoint(x: size.width * cloudPos.x,
                                  y: size.height * cloudPos.y)

        var new = watered
        for i in 0..<3 {
            let d = hypot(cloudCenter.x - centers[i].x, cloudCenter.y - centers[i].y)
            if d < 105 { new[i] = true }
        }

        // actualiza estado
        watered = new

        //  FIX: solo completa una vez
        if new.allSatisfy({ $0 }) && !didComplete {
            didComplete = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
                onComplete()
            }
        }
    }

    private func clamp(_ v: CGFloat, _ minV: CGFloat, _ maxV: CGFloat) -> CGFloat {
        min(max(v, minV), maxV)
    }
}

//
// MARK: - reaccion macetas
//

private struct TopMarksGreen: View {
    var body: some View {
        HStack(spacing: 14) {
            Capsule(style: .continuous)
                .fill(Color(hex: "#7EA356"))
                .frame(width: 6, height: 18)
                .opacity(0.9)

            Capsule(style: .continuous)
                .fill(Color(hex: "#7EA356"))
                .frame(width: 6, height: 18)
                .opacity(0.9)

            Capsule(style: .continuous)
                .fill(Color(hex: "#7EA356"))
                .frame(width: 6, height: 18)
                .opacity(0.9)
        }
    }
}

private struct DottedGuideLine: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: rect.midX, y: rect.minY))
        p.addLine(to: CGPoint(x: rect.midX, y: rect.maxY))
        return p
    }
}

private struct PotShelfRow: View {
    let isWatered: Bool

    var body: some View {
        VStack(spacing: 10) {
            // Repisa
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(Color(hex: "#9C8B73").opacity(0.92))
                .frame(width: 250, height: 14)
                .shadow(color: .black.opacity(0.08), radius: 6, x: 0, y: 4)

            // Maceta
            ZStack {
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(Color(hex: "#E47E22"))
                    .frame(width: 110, height: 76)
                    .shadow(color: .black.opacity(0.08), radius: 8, x: 0, y: 6)

                Image(systemName: "leaf.fill")
                    .font(.system(size: 24, weight: .heavy))
                    .foregroundStyle(isWatered ? Color(hex: "#7EA356") : Color(hex: "#7EA356").opacity(0.30))
                    .animation(.easeInOut(duration: 0.2), value: isWatered)
            }
        }
    }
}

private struct CloudWithRain: View {
    let isRaining: Bool

    var body: some View {
        ZStack {
            // Nube
            ZStack {
                Circle().fill(Color.white.opacity(0.92)).frame(width: 58, height: 58).offset(x: -34, y: 8)
                Circle().fill(Color.white.opacity(0.92)).frame(width: 72, height: 72).offset(x: 0, y: 0)
                Circle().fill(Color.white.opacity(0.92)).frame(width: 56, height: 56).offset(x: 38, y: 12)

                RoundedRectangle(cornerRadius: 22, style: .continuous)
                    .fill(Color.white.opacity(0.92))
                    .frame(width: 160, height: 50)
                    .offset(y: 20)
                    .shadow(color: .black.opacity(0.12), radius: 10, x: 0, y: 8)
            }

            if isRaining {
                HStack(spacing: 10) {
                    RainDrop()
                    RainDrop()
                    RainDrop()
                }
                .offset(x: -18, y: 48)
            }
        }
    }

    private struct RainDrop: View {
        var body: some View {
            Capsule(style: .continuous)
                .fill(Color(hex: "#7DB7E8").opacity(0.95))
                .frame(width: 6, height: 18)
                .offset(y: 4)
        }
    }
}

private struct DragHintBubble: View {
    var body: some View {
        Circle()
            .fill(Color(hex: "#E6EDDA").opacity(0.9))
            .frame(width: 54, height: 54)
            .overlay(
                Image(systemName: "hand.point.up.left.fill")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundStyle(Color.black.opacity(0.55))
            )
            .shadow(color: .black.opacity(0.10), radius: 8, x: 0, y: 6)
    }
}
