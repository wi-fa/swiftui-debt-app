import SwiftUI

// MARK: - Themed Button
struct ThemedButton: View {
    let title: String
    let action: () -> Void
    var style: ButtonStyle = .primary
    var isDisabled: Bool = false
    @ObservedObject var theme: ThemeManager
    
    enum ButtonStyle {
        case primary
        case secondary
        case outline
    }
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(AppTheme.headline)
                .foregroundColor(textColor)
                .frame(maxWidth: .infinity)
                .frame(height: 56)
                .background(backgroundColor)
                .cornerRadius(AppTheme.cornerRadius)
                .overlay(
                    RoundedRectangle(cornerRadius: AppTheme.cornerRadius)
                        .stroke(borderColor, lineWidth: 2)
                )
        }
        .disabled(isDisabled)
        .opacity(isDisabled ? 0.6 : 1.0)
        .scaleEffect(isDisabled ? 0.98 : 1.0)
    }
    
    private var backgroundColor: Color {
        switch style {
        case .primary:
            return theme.primaryColor
        case .secondary:
            return theme.secondaryColor
        case .outline:
            return Color.clear
        }
    }
    
    private var textColor: Color {
        switch style {
        case .primary, .secondary:
            return .white
        case .outline:
            return theme.primaryColor
        }
    }
    
    private var borderColor: Color {
        switch style {
        case .primary, .secondary:
            return Color.clear
        case .outline:
            return theme.primaryColor
        }
    }
}

// MARK: - Themed Card
struct ThemedCard<Content: View>: View {
    let content: Content
    @ObservedObject var theme: ThemeManager
    var padding: CGFloat = AppTheme.padding
    
    init(theme: ThemeManager, padding: CGFloat = AppTheme.padding, @ViewBuilder content: () -> Content) {
        self.theme = theme
        self.padding = padding
        self.content = content()
    }
    
    var body: some View {
        content
            .padding(padding)
            .themedCard(theme)
    }
}

// MARK: - Hero Card
struct HeroCard: View {
    let title: String
    let subtitle: String
    let amount: Double
    let progress: Double
    let icon: String
    let color: Color
    @ObservedObject var theme: ThemeManager
    
    var body: some View {
        ThemedCard(theme: theme) {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    Image(systemName: icon)
                        .foregroundColor(color)
                        .font(.title)
                        .frame(width: 32, height: 32)
                    
                    Spacer()
                    
                    Text(amount, format: .currency(code: "SEK"))
                        .font(AppTheme.title)
                        .fontWeight(.bold)
                        .foregroundColor(theme.textColor)
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    Text(title)
                        .font(AppTheme.headline)
                        .foregroundColor(theme.textColor)
                    
                    Text(subtitle)
                        .font(AppTheme.caption)
                        .foregroundColor(theme.secondaryTextColor)
                }
                
                if progress > 0 {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text("Framsteg")
                                .font(AppTheme.smallCaption)
                                .foregroundColor(theme.secondaryTextColor)
                            
                            Spacer()
                            
                            Text("\(Int(progress * 100))%")
                                .font(AppTheme.smallCaption)
                                .fontWeight(.semibold)
                                .foregroundColor(color)
                        }
                        
                        ProgressView(value: progress)
                            .progressViewStyle(LinearProgressViewStyle(tint: color))
                            .scaleEffect(x: 1, y: 3, anchor: .center)
                    }
                }
            }
        }
    }
}

// MARK: - Action Card
struct ActionCard: View {
    let title: String
    let subtitle: String
    let icon: String
    let color: Color
    let action: () -> Void
    @ObservedObject var theme: ThemeManager
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 16) {
                ZStack {
                    Circle()
                        .fill(color.opacity(0.1))
                        .frame(width: 48, height: 48)
                    
                    Image(systemName: icon)
                        .foregroundColor(color)
                        .font(.title2)
                }
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(AppTheme.headline)
                        .foregroundColor(theme.textColor)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                    Text(subtitle)
                        .font(AppTheme.caption)
                        .foregroundColor(theme.secondaryTextColor)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                
                Image(systemName: "chevron.right")
                    .foregroundColor(theme.secondaryTextColor)
                    .font(.caption)
            }
            .padding(AppTheme.padding)
            .themedCard(theme)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// MARK: - Themed Text Field
struct ThemedTextField: View {
    let title: String
    let placeholder: String
    @Binding var text: String
    var keyboardType: UIKeyboardType = .default
    var isSecure: Bool = false
    var errorMessage: String?
    @ObservedObject var theme: ThemeManager
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(AppTheme.caption)
                .fontWeight(.semibold)
                .foregroundColor(theme.textColor)
            
            Group {
                if isSecure {
                    SecureField(placeholder, text: $text)
                } else {
                    TextField(placeholder, text: $text)
                        .keyboardType(keyboardType)
                }
            }
            .font(AppTheme.body)
            .padding(AppTheme.padding)
            .background(theme.cardBackground)
            .cornerRadius(AppTheme.smallCornerRadius)
            .overlay(
                RoundedRectangle(cornerRadius: AppTheme.smallCornerRadius)
                    .stroke(errorMessage != nil ? theme.secondaryColor : Color.clear, lineWidth: 2)
            )
            .foregroundColor(theme.textColor)
            
            if let errorMessage = errorMessage {
                Text(errorMessage)
                    .font(AppTheme.smallCaption)
                    .foregroundColor(theme.secondaryColor)
            }
        }
    }
}

// MARK: - Themed Currency Field
struct ThemedCurrencyField: View {
    let title: String
    let placeholder: String
    @Binding var amount: Double
    var errorMessage: String?
    @ObservedObject var theme: ThemeManager
    
    @State private var text: String = ""
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(AppTheme.caption)
                .fontWeight(.semibold)
                .foregroundColor(theme.textColor)
            
            TextField(placeholder, text: $text)
                .keyboardType(.decimalPad)
                .font(AppTheme.body)
                .padding(AppTheme.padding)
                .background(theme.cardBackground)
                .cornerRadius(AppTheme.smallCornerRadius)
                .overlay(
                    RoundedRectangle(cornerRadius: AppTheme.smallCornerRadius)
                        .stroke(errorMessage != nil ? theme.secondaryColor : Color.clear, lineWidth: 2)
                )
                .foregroundColor(theme.textColor)
                .onChange(of: text) { newValue in
                    let filtered = newValue.filter { $0.isNumber || $0 == "." }
                    if filtered != newValue {
                        text = filtered
                    }
                    amount = Double(filtered) ?? 0
                }
                .onAppear {
                    text = amount > 0 ? String(amount) : ""
                }
            
            if let errorMessage = errorMessage {
                Text(errorMessage)
                    .font(AppTheme.smallCaption)
                    .foregroundColor(theme.secondaryColor)
            }
        }
    }
}
