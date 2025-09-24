import SwiftUI

struct SplashView: View {
    @State private var isActive = false
    @State private var scale: CGFloat = 0.5
    @State private var opacity: Double = 0.0
    @StateObject private var theme = ThemeManager()
    
    var body: some View {
        if isActive {
            ContentView()
                .environmentObject(theme)
        } else {
            ZStack {
                // Enfärgad bakgrund baserat på tema
                theme.headerBackground
                    .ignoresSafeArea()
                
                // App Logo/Image - olika bilder för dark/light mode
                Image(theme.isDarkMode ? "SplashImageDark" : "SplashImageLight")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 120, height: 120)
                    .scaleEffect(scale)
                    .opacity(opacity)
            }
            .onAppear {
                withAnimation(.easeInOut(duration: 1.0)) {
                    scale = 1.0
                    opacity = 1.0
                }
                
                // Auto dismiss after 3 seconds
                DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
                    withAnimation(.easeInOut(duration: 0.5)) {
                        isActive = true
                    }
                }
            }
        }
    }
}

#Preview {
    SplashView()
}
