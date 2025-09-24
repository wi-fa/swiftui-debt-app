import SwiftUI

struct HeaderButton: View {
    let title: String
    let action: () -> Void
    @EnvironmentObject var theme: ThemeManager
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                Text(title)
                    .font(AppTheme.body)
                    .fontWeight(.semibold)
                    .foregroundColor(theme.isDarkMode ? .black : .white)
                
                Image(systemName: "arrow.right")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(theme.isDarkMode ? .black : .white)
                    .padding(.leading, 4)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
            .background(theme.headerButtonBackground)
            .cornerRadius(25)
        }
    }
}

#Preview {
    HeaderButton(title: "Skapa plan", action: {})
        .environmentObject(ThemeManager())
        .padding()
}
