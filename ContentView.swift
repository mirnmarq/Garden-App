import SwiftUI

enum Route: Hashable {
    case level1
    case level2
    case level3
}

struct ContentView: View {
    @State private var showSplash = true
    @State private var path = NavigationPath()

    var body: some View {
        if showSplash {
            SplashGardenView(onFinish: {
                withAnimation(.easeInOut(duration: 0.4)) {
                    showSplash = false
                }
            })
        } else {
            NavigationStack(path: $path) {
                Screen1Entryway {
                    path.append(Route.level1)
                }
                .navigationDestination(for: Route.self) { route in
                    switch route {
                    case .level1:
                        Screen2TapToPlant {
                            path.append(Route.level2)
                        }
                    case .level2:
                        Screen3DragToWater {
                            path.append(Route.level3)
                        }
                    case .level3:
                        Screen4PinchToZoom()
                    }
                }
            }
        }
    }
}
