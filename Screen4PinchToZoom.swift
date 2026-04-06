import SwiftUI

struct Screen4PinchToZoom: View {
    // Zoom
    @State private var baseScale: CGFloat = 1.0
    @GestureState private var pinchScale: CGFloat = 1.0

    // estado
    @State private var showCongrats = false
    @State private var didUnlock = false

    private var currentScale: CGFloat {
        clamp(baseScale * pinchScale, 1.0, 3.2)
    }

    var body: some View {
        ZStack {
            Color(hex: "#F6F0E3").ignoresSafeArea()

            CardContainer {
                VStack(spacing: 0) {
                    Spacer().frame(height: 18)

                    TopMarksGreen()
                        .padding(.top, 6)

                    Spacer().frame(height: 18)

                    Text("Level 3: See it\nClosely")
                        .font(.system(size: 38, weight: .heavy))
                        .foregroundStyle(Color(hex: "#2F3F2C"))
                        .multilineTextAlignment(.center)

                    Text("Use two fingers to\nstretch the image")
                        .font(.system(size: 22, weight: .semibold))
                        .foregroundStyle(Color(hex: "#7EA356"))
                        .multilineTextAlignment(.center)
                        .padding(.top, 8)

                    Spacer().frame(height: 18)

                    // Área de zoom + ayuda
                    ZStack {
                        RoundedRectangle(cornerRadius: 28, style: .continuous)
                            .fill(Color(hex: "#F7F0DD"))
                            .overlay(
                                RoundedRectangle(cornerRadius: 28, style: .continuous)
                                    .stroke(Color.black.opacity(0.04), lineWidth: 1)
                            )

                        FlowerWithBee()
                            .scaleEffect(currentScale)
                            .animation(.spring(response: 0.22, dampingFraction: 0.9), value: currentScale)

                        //  ayuda (se oculta al empezar a hacer zoom o al desbloquear)
                        if !didUnlock && currentScale < 1.05 {
                            PinchHintOverlay()
                                .transition(.opacity)
                        }
                    }
                    .frame(height: 360)
                    .padding(.horizontal, 18)
                    .gesture(
                        MagnificationGesture()
                            .updating($pinchScale) { value, state, _ in
                                state = value
                            }
                            .onEnded { value in
                                let newBase = clamp(baseScale * value, 1.0, 3.2)
                                baseScale = newBase

                                // Unlock una sola vez cuando cruza umbral
                                if newBase >= 2.1 && !didUnlock {
                                    didUnlock = true
                                    withAnimation(.easeInOut(duration: 0.25)) {
                                        showCongrats = true
                                    }
                                }
                            }
                    )

                    Spacer()

                    // Panel final
                    if showCongrats {
                        CongratsPanel()
                            .padding(.horizontal, 18)
                            .padding(.bottom, 18)
                            .transition(.move(edge: .bottom).combined(with: .opacity))
                    } else {
                        Spacer().frame(height: 18)
                    }
                }
                .padding(.horizontal, 22)
                .padding(.bottom, 10)
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 16)
        }
        .animation(.easeInOut(duration: 0.25), value: showCongrats)
    }

    private func clamp(_ v: CGFloat, _ minV: CGFloat, _ maxV: CGFloat) -> CGFloat {
        min(max(v, minV), maxV)
    }
}

//
// MARK: - marcas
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

//
// MARK: - mensaje final
//

private struct CongratsPanel: View {
    var body: some View {
        VStack(spacing: 14) {
            // Banner dorado
            ZStack {
                RoundedRectangle(cornerRadius: 22, style: .continuous)
                    .fill(Color(hex: "#C9A536"))

                VStack(spacing: 8) {
                    Text("Congratulations!")
                        .font(.system(size: 28, weight: .heavy))
                        .foregroundStyle(.white)

                    Text("You've mastered the basics")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(Color(hex: "#2F3F2C"))
                }
                .padding(.vertical, 16)
                .padding(.horizontal, 14)
            }
            .frame(height: 110)
            .shadow(color: .black.opacity(0.14), radius: 10, x: 0, y: 8)

            // Botón gris “Coming Soon”
            Button(action: {}) {
                VStack(spacing: 4) {
                    Text("Chapter 2: Security")
                        .font(.system(size: 22, weight: .heavy))
                    Text("(Coming Soon)")
                        .font(.system(size: 16, weight: .semibold))
                }
                .foregroundStyle(Color.black.opacity(0.25))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 18)
                .background(
                    RoundedRectangle(cornerRadius: 22, style: .continuous)
                        .fill(Color.white.opacity(0.65))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 22, style: .continuous)
                        .stroke(Color.black.opacity(0.08), lineWidth: 2)
                )
            }
            .disabled(true)
        }
    }
}

//
// MARK: - cómo hacer zoom
//

private struct PinchHintOverlay: View {
    var body: some View {
        VStack(spacing: 14) {
            // Burbuja con texto
            VStack(spacing: 8) {
                Text("Pinch to zoom")
                    .font(.system(size: 18, weight: .heavy))
                    .foregroundStyle(Color(hex: "#2F3F2C"))

                Text("Use two fingers")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(Color.black.opacity(0.45))
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(Color.white.opacity(0.82))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .stroke(Color.black.opacity(0.06), lineWidth: 1)
            )
            .shadow(color: .black.opacity(0.10), radius: 10, x: 0, y: 8)

            // Manitas + flechas
            ZStack {
                Image(systemName: "arrow.left.and.right")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(Color(hex: "#7EA356").opacity(0.85))

                HStack(spacing: 38) {
                    FingerBubble(icon: "hand.point.up.left.fill")
                    FingerBubble(icon: "hand.point.up.right.fill")
                }
            }
        }
        .padding(.bottom, 10)
    }

    private struct FingerBubble: View {
        let icon: String

        var body: some View {
            Circle()
                .fill(Color(hex: "#E6EDDA").opacity(0.92))
                .frame(width: 54, height: 54)
                .overlay(
                    Image(systemName: icon)
                        .font(.system(size: 18, weight: .bold))
                        .foregroundStyle(Color.black.opacity(0.55))
                )
                .shadow(color: .black.opacity(0.10), radius: 8, x: 0, y: 6)
        }
    }
}

//
// MARK: - ilustracion flor
//

private struct FlowerWithBee: View {
    var body: some View {
        ZStack {
            // aura
            Circle()
                .fill(Color(hex: "#F2E7C9"))
                .frame(width: 260, height: 260)

            // pétalos (8)
            ForEach(0..<8) { i in
                Capsule(style: .continuous)
                    .fill(Color(hex: "#FF7A3D").opacity(0.85))
                    .frame(width: 90, height: 180)
                    .offset(y: -25)
                    .rotationEffect(.degrees(Double(i) * 45))
            }

            // centro
            Circle()
                .fill(Color(hex: "#F2B34A"))
                .frame(width: 130, height: 130)

            Circle()
                .fill(Color(hex: "#F7C56B"))
                .frame(width: 92, height: 92)

            DotsRing()

            // tallo
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(Color(hex: "#86A96A"))
                .frame(width: 18, height: 120)
                .offset(y: 155)

            // abeja
            BeeSimple()
                .offset(x: 110, y: -35)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

private struct DotsRing: View {
    var body: some View {
        ZStack {
            ForEach(0..<14) { i in
                Circle()
                    .fill(Color(hex: "#8B5A2B").opacity(0.65))
                    .frame(width: 7, height: 7)
                    .offset(x: 36)
                    .rotationEffect(.degrees(Double(i) * (360.0 / 14.0)))
            }
        }
        .frame(width: 70, height: 70)
    }
}

private struct BeeSimple: View {
    var body: some View {
        ZStack {
            // alas
            Circle().fill(Color.white.opacity(0.6)).frame(width: 34, height: 24).offset(x: -10, y: -10)
            Circle().fill(Color.white.opacity(0.6)).frame(width: 34, height: 24).offset(x: 10, y: -10)

            // cuerpo
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(Color(hex: "#F2B000"))
                .frame(width: 54, height: 40)

            // rayas
            Rectangle().fill(Color.black.opacity(0.2)).frame(width: 6, height: 40).offset(x: -10)
            Rectangle().fill(Color.black.opacity(0.2)).frame(width: 6, height: 40).offset(x: 8)

            // ojitos
            Circle().fill(Color.black.opacity(0.55)).frame(width: 5, height: 5).offset(x: 14, y: -4)
            Circle().fill(Color.black.opacity(0.55)).frame(width: 5, height: 5).offset(x: 20, y: -4)
        }
    }
}
