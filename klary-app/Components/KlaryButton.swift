import SwiftUI

struct KlaryButton: View {
    let title: String
    let action: () -> Void
    var style: ButtonStyle = .primary
    var isDisabled: Bool = false
    
    enum ButtonStyle {
        case primary
        case secondary
        case destructive
    }
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(textColor)
                .frame(maxWidth: .infinity)
                .frame(height: 50)
                .background(backgroundColor)
                .cornerRadius(12)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(borderColor, lineWidth: 1)
                )
        }
        .disabled(isDisabled)
        .opacity(isDisabled ? 0.6 : 1.0)
    }
    
    private var backgroundColor: Color {
        switch style {
        case .primary:
            return Color.blue
        case .secondary:
            return Color.clear
        case .destructive:
            return Color.red
        }
    }
    
    private var textColor: Color {
        switch style {
        case .primary:
            return Color.white
        case .secondary:
            return Color.blue
        case .destructive:
            return Color.white
        }
    }
    
    private var borderColor: Color {
        switch style {
        case .primary:
            return Color.clear
        case .secondary:
            return Color.blue
        case .destructive:
            return Color.clear
        }
    }
}

#Preview {
    VStack(spacing: 16) {
        KlaryButton(title: "Primary Button", action: {})
        KlaryButton(title: "Secondary Button", action: {}, style: .secondary)
        KlaryButton(title: "Destructive Button", action: {}, style: .destructive)
        KlaryButton(title: "Disabled Button", action: {}, isDisabled: true)
    }
    .padding()
}
