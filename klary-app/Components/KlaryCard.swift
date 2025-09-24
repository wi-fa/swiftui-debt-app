import SwiftUI

struct KlaryCard<Content: View>: View {
    let content: Content
    var padding: CGFloat = 16
    var backgroundColor: Color = Color(.systemBackground)
    var cornerRadius: CGFloat = 12
    var shadowRadius: CGFloat = 2
    
    init(padding: CGFloat = 16, backgroundColor: Color = Color(.systemBackground), cornerRadius: CGFloat = 12, shadowRadius: CGFloat = 2, @ViewBuilder content: () -> Content) {
        self.padding = padding
        self.backgroundColor = backgroundColor
        self.cornerRadius = cornerRadius
        self.shadowRadius = shadowRadius
        self.content = content()
    }
    
    var body: some View {
        content
            .padding(padding)
            .background(backgroundColor)
            .cornerRadius(cornerRadius)
            .shadow(color: Color.black.opacity(0.1), radius: shadowRadius, x: 0, y: 1)
    }
}

struct DashboardCard: View {
    let title: String
    let subtitle: String
    let amount: Double
    let progress: Double
    let icon: String
    let color: Color
    
    var body: some View {
        KlaryCard {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Image(systemName: icon)
                        .foregroundColor(color)
                        .font(.title2)
                    
                    Spacer()
                    
                    Text(amount, format: .currency(code: "SEK"))
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)
                }
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.headline)
                        .foregroundColor(.primary)
                    
                    Text(subtitle)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                if progress > 0 {
                    ProgressView(value: progress)
                        .progressViewStyle(LinearProgressViewStyle(tint: color))
                        .scaleEffect(x: 1, y: 2, anchor: .center)
                }
            }
        }
    }
}

#Preview {
    VStack(spacing: 16) {
        KlaryCard {
            Text("Basic Card Content")
        }
        
        DashboardCard(
            title: "Total Skuld",
            subtitle: "Din totala skuld",
            amount: 57000,
            progress: 0.3,
            icon: "creditcard.fill",
            color: .red
        )
    }
    .padding()
}
