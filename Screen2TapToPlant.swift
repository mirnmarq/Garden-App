import SwiftUI

struct Screen2TapToPlant: View {
    let onComplete: () -> Void
    @State private var planted = [false, false, false]

    var body: some View {
        ZStack {
            Color(hex: "#F6F0E3").ignoresSafeArea()

            CardContainer {
                VStack(spacing: 0) {
                    Spacer().frame(height: 28)

                    Text("Level 1: Tap to Plant")
                        .font(.system(size: 30, weight: .heavy))
                        .foregroundStyle(Color(hex: "#2F3F2C"))
                        .multilineTextAlignment(.center)

                    Text("Tap the screen with your finger")
                        .font(.system(size: 22, weight: .semibold))
                        .foregroundStyle(Color(hex: "#7EA356"))
                        .padding(.top, 6)

                    Spacer().frame(height: 24)

                    VStack(spacing: 26) {
                        ForEach(0..<3, id: \.self) { i in
                            PotCardTap(isPlanted: planted[i]) {
                                plant(i)
                            }
                        }
                    }

                    Spacer()
                }
                .padding(.horizontal, 22)
                .padding(.bottom, 22)
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 16)
        }
    }

    private func plant(_ i: Int) {
        guard planted[i] == false else { return }
        planted[i] = true

        if planted.allSatisfy({ $0 }) {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                onComplete()
            }
        }
    }
}

private struct PotCardTap: View {
    let isPlanted: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 10) {
                // Hint icon (tap)
                Circle()
                    .fill(Color(hex: "#E6EDDA").opacity(0.9))
                    .frame(width: 52, height: 52)
                    .overlay(
                        Image(systemName: "hand.tap.fill")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundStyle(Color.black.opacity(0.55))
                    )
                    .opacity(isPlanted ? 0.0 : 1.0)
                    .animation(.easeInOut(duration: 0.2), value: isPlanted)

                // Pot + shelf
                VStack(spacing: 10) {
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(Color(hex: "#9C8B73").opacity(0.9))
                        .frame(width: 200, height: 14)

                    ZStack {
                        RoundedRectangle(cornerRadius: 18, style: .continuous)
                            .fill(Color(hex: "#E47E22"))
                            .frame(width: 110, height: 74)

                        if isPlanted {
                            Image(systemName: "leaf.fill")
                                .font(.system(size: 28, weight: .heavy))
                                .foregroundStyle(Color(hex: "#7EA356"))
                                .transition(.scale.combined(with: .opacity))
                        }
                    }
                }
            }
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(.plain)
    }
}
