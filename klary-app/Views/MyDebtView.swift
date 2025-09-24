import SwiftUI

struct MyDebtView: View {
    @StateObject private var debtStore = DebtStore()
    @State private var showingAddDebt = false
    @State private var showingEditDebt: SimpleDebt?
    @EnvironmentObject var theme: ThemeManager
    
    var body: some View {
        NavigationView {
            VStack {
                if debtStore.debts.isEmpty {
                    EmptyDebtView(showingAddDebt: $showingAddDebt)
                } else {
                    List {
                        // Dashboard Cards Section
                        Section {
                            VStack(spacing: AppTheme.padding) {
                                // Total Skuld Card
                                HeroCard(
                                    title: "Total Skuld",
                                    subtitle: "Din totala skuld just nu",
                                    amount: debtStore.totalDebt,
                                    progress: 0,
                                    icon: "creditcard.fill",
                                    color: theme.secondaryColor,
                                    theme: theme
                                )
                                
                                // Återbetalt Card
                                HeroCard(
                                    title: "Återbetalt",
                                    subtitle: "Belopp du betalat tillbaka",
                                    amount: debtStore.totalPaidOff,
                                    progress: debtStore.progressPercentage,
                                    icon: "checkmark.circle.fill",
                                    color: theme.accentColor,
                                    theme: theme
                                )
                                
                                // Framsteg Card
                                HeroCard(
                                    title: "Framsteg",
                                    subtitle: "Din skuldsanerings-progress",
                                    amount: 0,
                                    progress: debtStore.progressPercentage,
                                    icon: "chart.line.uptrend.xyaxis",
                                    color: theme.primaryColor,
                                    theme: theme
                                )
                            }
                            .listRowBackground(Color.clear)
                            .listRowSeparator(.hidden)
                        }
                        
                        // Debts Section
                        Section("Dina skulder") {
                            ForEach(debtStore.debts) { debt in
                                DebtRow(debt: debt) {
                                    showingEditDebt = debt
                                }
                            }
                            .onDelete(perform: deleteDebts)
                        }
                    }
                }
            }
            .themedBackground(theme)
            .navigationTitle("Mina Skulder")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingAddDebt = true }) {
                        Image(systemName: "plus")
                            .foregroundColor(theme.iconColor)
                    }
                }
            }
        }
        .sheet(isPresented: $showingAddDebt) {
            SimpleAddDebtModalView(debtStore: debtStore)
        }
    }
    
    private func deleteDebts(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                debtStore.deleteDebt(debtStore.debts[index])
            }
        }
    }
}

struct EmptyDebtView: View {
    @Binding var showingAddDebt: Bool
    @EnvironmentObject var theme: ThemeManager
    
    var body: some View {
        VStack(spacing: AppTheme.largePadding) {
            Spacer()
            
            Image(systemName: "creditcard.trianglebadge.exclamationmark")
                .font(.system(size: 60))
                .foregroundColor(theme.secondaryTextColor)
            
            VStack(spacing: 8) {
                Text("Inga skulder registrerade")
                    .font(AppTheme.title)
                    .fontWeight(.semibold)
                    .foregroundColor(theme.textColor)
                
                Text("Lägg till din första skuld för att komma igång med din skuldsaneringsplan")
                    .font(AppTheme.body)
                    .foregroundColor(theme.secondaryTextColor)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
            }
            
            ThemedButton(
                title: "Lägg till skuld",
                action: { showingAddDebt = true },
                style: .primary,
                theme: theme
            )
            .padding(.horizontal, 32)
            
            Spacer()
        }
        .themedBackground(theme)
    }
}

struct DebtRow: View {
    let debt: SimpleDebt
    let onEdit: () -> Void
    @EnvironmentObject var theme: ThemeManager
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(debt.name)
                        .font(AppTheme.headline)
                        .foregroundColor(theme.textColor)
                    
                    Text(debt.category)
                        .font(AppTheme.caption)
                        .foregroundColor(theme.secondaryTextColor)
                }
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: 4) {
                    Text(debt.currentBalance, format: .currency(code: "SEK"))
                        .font(AppTheme.headline)
                        .foregroundColor(theme.secondaryColor)
                    
                    Text("Min: \(debt.minimumPayment, format: .currency(code: "SEK"))")
                        .font(AppTheme.caption)
                        .foregroundColor(theme.secondaryTextColor)
                }
            }
            
            HStack {
                Text("Ränta: \(debt.interestRate, format: .percent.precision(.fractionLength(1)))")
                    .font(AppTheme.caption)
                    .foregroundColor(theme.secondaryTextColor)
                
                Spacer()
                
                if debt.isPaidOff {
                    Text("Återbetald")
                        .font(AppTheme.caption)
                        .fontWeight(.medium)
                        .foregroundColor(theme.accentColor)
                } else {
                    Text("Aktiv")
                        .font(AppTheme.caption)
                        .fontWeight(.medium)
                        .foregroundColor(theme.primaryColor)
                }
            }
        }
        .padding(.vertical, 4)
        .contentShape(Rectangle())
        .onTapGesture {
            onEdit()
        }
    }
}

#Preview {
    MyDebtView()
        .environmentObject(ThemeManager())
}
