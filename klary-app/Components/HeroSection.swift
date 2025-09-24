import SwiftUI

struct HeroSection: View {
    @EnvironmentObject var theme: ThemeManager
    let onCreatePlan: () -> Void
    
    var body: some View {
        VStack(spacing: 0) {
            // Hero Section - 75% of screen height
            GeometryReader { geometry in
                VStack(spacing: 0) {
                    Spacer(minLength: 0.1) // Mindre utrymme överst
                    
                    // Hero Image
                    Image("HeroImage")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(maxWidth: 250, maxHeight: 250)
                    
                    // Hero Text - direkt under bilden
                    VStack(spacing: 12) { // Balanserat mellanrum mellan texterna
                        Text("Bli klar med avbetalningarna")
                            .font(AppTheme.title)
                            .fontWeight(.bold)
                            .foregroundColor(theme.secondaryTextColor)
                            .multilineTextAlignment(.center)
                        
                        Text("Kom igång med klary och lägg upp en plan med oss")
                            .font(AppTheme.body)
                            .foregroundColor(theme.textColor)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, AppTheme.padding)
                    }
                    .padding(.top, 16) // Liten, positiv padding
                    
                    // Hero Button - ny HeaderButton
                    HeaderButton(title: "Skapa plan", action: onCreatePlan)
                        .environmentObject(theme)
                        .padding(.top, 20) // Balanserat mellanrum till knappen
                    
                    Spacer(minLength: 20) // Balanserat utrymme nedtill
                }
                .frame(width: geometry.size.width, height: geometry.size.height)
            }
            .frame(height: UIScreen.main.bounds.height * 0.75) // 75% of screen height
            .padding(.top, -150)
        }
    }
}

#Preview {
    HeroSection(onCreatePlan: {})
        .environmentObject(ThemeManager())
        .padding()
}
