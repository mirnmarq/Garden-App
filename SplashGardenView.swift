import SwiftUI

struct SplashGardenView: View {
    let onFinish: () -> Void
    
    @State private var animate = false
    
    var body: some View {
        ZStack {
            
            // imagen de fondo
            Image("garden")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
            
            Color(hex: "#F6F0E3")
                .opacity(0.55)
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                
                Spacer()
                
                Text("Your learning begins here.")
                    .font(.system(size: 30, weight: .heavy))
                    .foregroundStyle(Color(hex: "#2F3F2C"))
                    .multilineTextAlignment(.center)
                    .opacity(animate ? 1 : 0)
                    .offset(y: animate ? 0 : 20)
                
                Text("Let’s water knowledge together.")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(Color(hex: "#7EA356"))
                    .multilineTextAlignment(.center)
                    .opacity(animate ? 1 : 0)
                    .offset(y: animate ? 0 : 20)
                
                Spacer()
                
                ProgressView()
                    .tint(Color(hex: "#7EA356"))
                    .scaleEffect(1.3)
                    .padding(.bottom, 40)
            }
            .padding(.horizontal, 30)
        }
        .onAppear {
            withAnimation(.easeOut(duration: 1.0)) {
                animate = true
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
                onFinish()
            }
        }
    }
}
