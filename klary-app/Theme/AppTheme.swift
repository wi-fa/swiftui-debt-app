import SwiftUI

// MARK: - Color Extension
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

struct AppTheme {
    // MARK: - Colors
    
    // Dark Mode Colors
    static let darkBackground = Color(hex: "160e20") // Main bakgrund
    static let darkHeaderBackground = Color(hex: "0a0510") // Header bakgrund
    static let darkCardBackground = Color(hex: "291d39") // Knappar och cards
    static let darkPrimary = Color(red: 0.4, green: 0.2, blue: 0.8) // Mörklila
    static let darkSecondary = Color(red: 1.0, green: 0.5, blue: 0.0) // Orange
    static let darkAccent = Color(red: 0.6, green: 0.3, blue: 0.9) // Ljusare lila
    static let darkText = Color(hex: "928b90") // grey
    static let darkSecondaryText = Color(hex: "faf5ee") // white
    static let darkIconColor = Color(hex: "fbf6ef") // Alla ikoner
    static let darkHeaderButtonBackground = Color(hex: "ffffff") // Header knapp bakgrund (dark mode)
    
    // Light Mode Colors
    static let lightBackground = Color(hex: "f5ece0") // Main bakgrund
    static let lightHeaderBackground = Color(hex: "ffd46f") // Header bakgrund
    static let lightCardBackground = Color(hex: "ffffff") // Knappar och cards
    static let lightPrimary = Color(red: 0.4, green: 0.2, blue: 0.8) // Samma mörklila
    static let lightSecondary = Color(red: 1.0, green: 0.5, blue: 0.0) // Samma orange
    static let lightAccent = Color(red: 0.6, green: 0.3, blue: 0.9) // Samma ljusare lila
    static let lightText = Color(hex: "715c2f") // Mörk text
    static let lightSecondaryText = Color(hex: "1c1408")
    static let lightIconColor = Color(hex: "1c1408") // Alla ikoner
    static let lightHeaderButtonBackground = Color(hex: "291d39") // Header knapp bakgrund (light mode)
    
    // MARK: - Typography
    static let largeTitle = Font.system(size: 32, weight: .bold, design: .rounded)
    static let title = Font.system(size: 24, weight: .semibold, design: .rounded)
    static let headline = Font.system(size: 18, weight: .semibold, design: .rounded)
    static let body = Font.system(size: 16, weight: .regular, design: .rounded)
    static let caption = Font.system(size: 14, weight: .medium, design: .rounded)
    static let smallCaption = Font.system(size: 12, weight: .medium, design: .rounded)
    
    // MARK: - Spacing
    static let padding: CGFloat = 16
    static let smallPadding: CGFloat = 8
    static let largePadding: CGFloat = 24
    static let xLargePadding: CGFloat = 50
    static let cornerRadius: CGFloat = 16
    static let smallCornerRadius: CGFloat = 8
    
    // MARK: - Shadows
    static let cardShadow = Color.black.opacity(0.1)
    static let cardShadowRadius: CGFloat = 8
    static let cardShadowOffset = CGSize(width: 0, height: 4)
}

// MARK: - Theme Environment
class ThemeManager: ObservableObject {
    @Published var isDarkMode: Bool = true
    
    var backgroundColor: Color {
        isDarkMode ? AppTheme.darkBackground : AppTheme.lightBackground
    }
    
    var headerBackground: Color {
        isDarkMode ? AppTheme.darkHeaderBackground : AppTheme.lightHeaderBackground
    }
    
    var cardBackground: Color {
        isDarkMode ? AppTheme.darkCardBackground : AppTheme.lightCardBackground
    }
    
    var primaryColor: Color {
        isDarkMode ? AppTheme.darkPrimary : AppTheme.lightPrimary
    }
    
    var secondaryColor: Color {
        isDarkMode ? AppTheme.darkSecondary : AppTheme.lightSecondary
    }
    
    var accentColor: Color {
        isDarkMode ? AppTheme.darkAccent : AppTheme.lightAccent
    }
    
    var textColor: Color {
        isDarkMode ? AppTheme.darkText : AppTheme.lightText
    }
    
    var secondaryTextColor: Color {
        isDarkMode ? AppTheme.darkSecondaryText : AppTheme.lightSecondaryText
    }
    
    var iconColor: Color {
        isDarkMode ? AppTheme.darkIconColor : AppTheme.lightIconColor
    }
    
    var headerButtonBackground: Color {
        isDarkMode ? AppTheme.darkHeaderButtonBackground : AppTheme.lightHeaderButtonBackground
    }
}

// MARK: - View Extensions
extension View {
    func themedBackground(_ theme: ThemeManager) -> some View {
        self.background(theme.backgroundColor)
    }
    
    func themedCard(_ theme: ThemeManager) -> some View {
        self
            .background(theme.cardBackground)
            .cornerRadius(AppTheme.cornerRadius)
            .shadow(
                color: AppTheme.cardShadow,
                radius: AppTheme.cardShadowRadius,
                x: AppTheme.cardShadowOffset.width,
                y: AppTheme.cardShadowOffset.height
            )
    }
}