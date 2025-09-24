import SwiftUI

struct KlaryTextField: View {
    let title: String
    let placeholder: String
    @Binding var text: String
    var keyboardType: UIKeyboardType = .default
    var isSecure: Bool = false
    var errorMessage: String?
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundColor(.primary)
            
            Group {
                if isSecure {
                    SecureField(placeholder, text: $text)
                } else {
                    TextField(placeholder, text: $text)
                        .keyboardType(keyboardType)
                }
            }
            .padding(12)
            .background(Color(.systemGray6))
            .cornerRadius(8)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(errorMessage != nil ? Color.red : Color.clear, lineWidth: 1)
            )
            
            if let errorMessage = errorMessage {
                Text(errorMessage)
                    .font(.caption)
                    .foregroundColor(.red)
            }
        }
    }
}

struct KlaryCurrencyField: View {
    let title: String
    let placeholder: String
    @Binding var amount: Double
    var errorMessage: String?
    
    @State private var text: String = ""
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundColor(.primary)
            
            TextField(placeholder, text: $text)
                .keyboardType(.decimalPad)
                .padding(12)
                .background(Color(.systemGray6))
                .cornerRadius(8)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(errorMessage != nil ? Color.red : Color.clear, lineWidth: 1)
                )
                .onChange(of: text) { newValue in
                    // Remove non-numeric characters except decimal point
                    let filtered = newValue.filter { $0.isNumber || $0 == "." }
                    if filtered != newValue {
                        text = filtered
                    }
                    
                    // Convert to Double
                    amount = Double(filtered) ?? 0
                }
                .onAppear {
                    text = amount > 0 ? String(amount) : ""
                }
            
            if let errorMessage = errorMessage {
                Text(errorMessage)
                    .font(.caption)
                    .foregroundColor(.red)
            }
        }
    }
}

#Preview {
    VStack(spacing: 16) {
        KlaryTextField(
            title: "Namn",
            placeholder: "Ange ditt namn",
            text: .constant("")
        )
        
        KlaryCurrencyField(
            title: "Belopp",
            placeholder: "0",
            amount: .constant(0)
        )
        
        KlaryTextField(
            title: "E-post",
            placeholder: "din@email.com",
            text: .constant(""),
            keyboardType: .emailAddress
        )
    }
    .padding()
}
