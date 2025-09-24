import Foundation

struct SimpleDebt: Identifiable, Codable {
    let id = UUID()
    var name: String
    var amount: Double
    var currentBalance: Double
    var interestRate: Double
    var minimumPayment: Double
    var category: String
    var dueDate: Date?
    var isPaidOff: Bool
    var createdAt: Date
    var updatedAt: Date
    
    init(name: String, amount: Double, currentBalance: Double, interestRate: Double, minimumPayment: Double, category: String, dueDate: Date? = nil) {
        self.name = name
        self.amount = amount
        self.currentBalance = currentBalance
        self.interestRate = interestRate
        self.minimumPayment = minimumPayment
        self.category = category
        self.dueDate = dueDate
        self.isPaidOff = false
        self.createdAt = Date()
        self.updatedAt = Date()
    }
}

class DebtStore: ObservableObject {
    @Published var debts: [SimpleDebt] = []
    
    init() {
        // Add some sample data
        debts = [
            SimpleDebt(name: "Kreditkort", amount: 15000, currentBalance: 12000, interestRate: 19.9, minimumPayment: 500, category: "Kreditkort"),
            SimpleDebt(name: "Lån", amount: 50000, currentBalance: 45000, interestRate: 8.5, minimumPayment: 2000, category: "Lån")
        ]
    }
    
    func addDebt(_ debt: SimpleDebt) {
        debts.append(debt)
    }
    
    func updateDebt(_ debt: SimpleDebt) {
        if let index = debts.firstIndex(where: { $0.id == debt.id }) {
            debts[index] = debt
        }
    }
    
    func deleteDebt(_ debt: SimpleDebt) {
        debts.removeAll { $0.id == debt.id }
    }
    
    var totalDebt: Double {
        debts.reduce(0) { $0 + $1.currentBalance }
    }
    
    var totalPaidOff: Double {
        debts.reduce(0) { $0 + ($1.amount - $1.currentBalance) }
    }
    
    var progressPercentage: Double {
        let totalAmount = debts.reduce(0) { $0 + $1.amount }
        return totalAmount > 0 ? totalPaidOff / totalAmount : 0
    }
}
