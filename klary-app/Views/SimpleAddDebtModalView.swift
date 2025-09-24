import SwiftUI

struct SimpleAddDebtModalView: View {
    @Environment(\.dismiss) private var dismiss
    @ObservedObject var debtStore: DebtStore
    
    @State private var name = ""
    @State private var amount: Double = 0
    @State private var currentBalance: Double = 0
    @State private var interestRate: Double = 0
    @State private var minimumPayment: Double = 0
    @State private var category = "Övrigt"
    @State private var dueDate = Date()
    @State private var hasDueDate = false
    
    @State private var showingError = false
    @State private var errorMessage = ""
    
    private let categories = ["Kreditkort", "Lån", "Räkningar", "Skatteskuld", "Övrigt"]
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // Header
                    VStack(spacing: 8) {
                        Text("Lägg till skuld")
                            .font(.title2)
                            .fontWeight(.bold)
                        
                        Text("Fyll i informationen om din skuld")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding(.top, 20)
                    
                    // Form
                    VStack(spacing: 16) {
                        KlaryTextField(
                            title: "Namn på skulden",
                            placeholder: "t.ex. Kreditkort, Lån, etc.",
                            text: $name
                        )
                        
                        KlaryCurrencyField(
                            title: "Ursprungligt belopp",
                            placeholder: "0",
                            amount: $amount
                        )
                        
                        KlaryCurrencyField(
                            title: "Nuvarande saldo",
                            placeholder: "0",
                            amount: $currentBalance
                        )
                        
                        KlaryCurrencyField(
                            title: "Ränta (%)",
                            placeholder: "0",
                            amount: $interestRate
                        )
                        
                        KlaryCurrencyField(
                            title: "Minsta betalning per månad",
                            placeholder: "0",
                            amount: $minimumPayment
                        )
                        
                        // Category Picker
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Kategori")
                                .font(.subheadline)
                                .fontWeight(.medium)
                                .foregroundColor(.primary)
                            
                            Picker("Kategori", selection: $category) {
                                ForEach(categories, id: \.self) { category in
                                    Text(category).tag(category)
                                }
                            }
                            .pickerStyle(SegmentedPickerStyle())
                        }
                        
                        // Due Date Toggle
                        VStack(alignment: .leading, spacing: 8) {
                            Toggle("Har förfallodatum", isOn: $hasDueDate)
                                .font(.subheadline)
                                .fontWeight(.medium)
                            
                            if hasDueDate {
                                DatePicker("Förfallodatum", selection: $dueDate, displayedComponents: .date)
                                    .datePickerStyle(CompactDatePickerStyle())
                            }
                        }
                    }
                    .padding(.horizontal, 16)
                    
                    Spacer(minLength: 100)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Avbryt") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Spara") {
                        saveDebt()
                    }
                    .disabled(!isFormValid)
                }
            }
        }
        .alert("Fel", isPresented: $showingError) {
            Button("OK") { }
        } message: {
            Text(errorMessage)
        }
    }
    
    private var isFormValid: Bool {
        !name.isEmpty && amount > 0 && currentBalance > 0
    }
    
    private func saveDebt() {
        let newDebt = SimpleDebt(
            name: name,
            amount: amount,
            currentBalance: currentBalance,
            interestRate: interestRate,
            minimumPayment: minimumPayment,
            category: category,
            dueDate: hasDueDate ? dueDate : nil
        )
        
        debtStore.addDebt(newDebt)
        dismiss()
    }
}

#Preview {
    SimpleAddDebtModalView(debtStore: DebtStore())
}
