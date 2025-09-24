import SwiftUI
import LocalAuthentication

class AuthenticationManager: ObservableObject {
    @Published var isAuthenticated = false
    @Published var isBiometricAvailable = false
    @Published var biometricType: LABiometryType = .none
    
    private let context = LAContext()
    
    init() {
        checkBiometricAvailability()
    }
    
    func authenticateWithBiometric() {
        guard isBiometricAvailable else { return }
        
        let reason = "Använd \(biometricType == .faceID ? "Face ID" : "Touch ID") för att öppna KLARY"
        
        context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: reason) { [weak self] success, error in
            DispatchQueue.main.async {
                if success {
                    self?.isAuthenticated = true
                    NotificationCenter.default.post(name: .init("AuthenticationSuccess"), object: nil)
                } else {
                    print("Biometric authentication failed: \(error?.localizedDescription ?? "Unknown error")")
                }
            }
        }
    }
    
    func authenticateWithPin(_ pin: String) -> Bool {
        guard let userData = getUserData() else { return false }
        let success = pin == userData.pinCode
        if success {
            isAuthenticated = true
            NotificationCenter.default.post(name: .init("AuthenticationSuccess"), object: nil)
        }
        return success
    }
    
    func logout() {
        isAuthenticated = false
    }
    
    private func checkBiometricAvailability() {
        var error: NSError?
        
        if context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error) {
            isBiometricAvailable = true
            biometricType = context.biometryType
        }
    }
    
    private func getUserData() -> UserData? {
        guard let data = UserDefaults.standard.data(forKey: "userData") else { return nil }
        return try? JSONDecoder().decode(UserData.self, from: data)
    }
}
