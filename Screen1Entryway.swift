import SwiftUI

struct Screen1Entryway: View {
    let onStart: () -> Void
    
    @State private var secondsLeft: Int = 10
    @State private var didStart = false
    @State private var timer: Timer?

    var body: some View {
        ZStack {
            Color(hex: "#F6F0E3").ignoresSafeArea()

            CardContainer {
                VStack(spacing: 0) {
                    
                    Spacer().frame(height: 30)

                    // título en grande
                    Text("The Entryway")
                        .font(.system(size: 44, weight: .heavy))
                        .foregroundStyle(Color(hex: "#2F3F2C"))
                        .multilineTextAlignment(.center)

                    Spacer().frame(height: 8)

                    // Cuenta regresiva automatica
                    Text("\(secondsLeft)")
                        .font(.system(size: 72, weight: .black))
                        .foregroundStyle(Color(hex: "#7EA356"))
                        .padding(.vertical, 6)
                        .animation(.easeInOut, value: secondsLeft)

                    Text("Entering your interactive garden")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(Color(hex: "#7EA356"))
                        .multilineTextAlignment(.center)
                        .padding(.bottom, 16)

                    // Imagen
                    Image("entryway_greenhouse")
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: 280)
                        .shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: 10)

                    Spacer()

                    PrimaryButton(title: "Start My Digital Journey") {
                        startNow()
                    }
                    .padding(.horizontal, 26)

                    Text("Chapter 1: Sowing Seeds")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(Color.black.opacity(0.45))
                        .padding(.top, 12)
                        .padding(.bottom, 26)
                }
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 16)
        }
        .onAppear {
            startCountdown()
        }
        .onDisappear {
            stopCountdown()
        }
    }

    private func startCountdown() {
        guard timer == nil else { return }
        
        secondsLeft = 10
        
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            if secondsLeft > 0 {
                secondsLeft -= 1
            } else {
                stopCountdown()
                startNow()
            }
        }
    }

    private func stopCountdown() {
        timer?.invalidate()
        timer = nil
    }

    private func startNow() {
        guard !didStart else { return }
        didStart = true
        stopCountdown()
        onStart()
    }
}
