import SwiftUI
import LocalAuthentication

struct LockScreenView: View {
    @StateObject private var authManager = AuthenticationManager()
    @State private var pinCode = ""
    @State private var showingError = false
    @State private var errorMessage = ""
    @State private var isAppActive = true
    
    @EnvironmentObject var theme: ThemeManager
    
    var body: some View {
        ZStack {
            theme.headerBackground
                .ignoresSafeArea(.all, edges: .all)
            
            VStack(spacing: 40) {
                // App Logo
                Image("HeroImage")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(maxWidth: 120, maxHeight: 120)
                
                VStack(spacing: 16) {
                    Text("Välkommen tillbaka")
                        .font(AppTheme.title)
                        .fontWeight(.bold)
                        .foregroundColor(theme.textColor)
                    
                    Text("Ange din PIN-kod eller använd biometrisk autentisering")
                        .font(AppTheme.body)
                        .foregroundColor(theme.secondaryTextColor)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 20)
                }
                
                // PIN Code Input
                VStack(spacing: 20) {
                    HStack(spacing: 12) {
                        ForEach(0..<4, id: \.self) { index in
                            Circle()
                                .fill(index < pinCode.count ? theme.accentColor : theme.secondaryTextColor.opacity(0.3))
                                .frame(width: 16, height: 16)
                        }
                    }
                    
                    if showingError {
                        Text(errorMessage)
                            .font(AppTheme.caption)
                            .foregroundColor(.red)
                            .multilineTextAlignment(.center)
                    }
                }
                
                // Biometric Button
                if authManager.isBiometricAvailable {
                    Button(action: {
                        authManager.authenticateWithBiometric()
                    }) {
                        HStack(spacing: 12) {
                            Image(systemName: authManager.biometricType == .faceID ? "faceid" : "touchid")
                                .font(.title2)
                            
                            Text("Använd \(authManager.biometricType == .faceID ? "Face ID" : "Touch ID")")
                                .font(AppTheme.body)
                        }
                        .foregroundColor(theme.textColor)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 12)
                        .background(theme.cardBackground)
                        .cornerRadius(25)
                    }
                }
                
                // Number Pad
                VStack(spacing: 16) {
                    ForEach(0..<3, id: \.self) { row in
                        HStack(spacing: 16) {
                            ForEach(0..<3, id: \.self) { col in
                                let number = row * 3 + col + 1
                                NumberButton(number: number, action: addNumber)
                            }
                        }
                    }
                    
                    HStack(spacing: 16) {
                        // Empty space
                        Spacer()
                            .frame(width: 60, height: 60)
                        
                        // 0
                        NumberButton(number: 0, action: addNumber)
                        
                        // Delete
                        Button(action: deleteNumber) {
                            Image(systemName: "delete.left")
                                .font(.title2)
                                .foregroundColor(theme.textColor)
                        }
                        .frame(width: 60, height: 60)
                    }
                }
                .padding(.horizontal, 40)
            }
        }
        .onAppear {
            // Try biometric authentication automatically
            if authManager.isBiometricAvailable {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    authManager.authenticateWithBiometric()
                }
            }
        }
        .onChange(of: authManager.isAuthenticated) { isAuthenticated in
            if isAuthenticated {
                // Authentication successful, dismiss lock screen
                // This will be handled by the parent view
            }
        }
        .onChange(of: pinCode) { newPin in
            if newPin.count == 4 {
                if authManager.authenticateWithPin(newPin) {
                    authManager.isAuthenticated = true
                } else {
                    showError("Fel PIN-kod")
                    pinCode = ""
                }
            }
        }
        .onReceive(NotificationCenter.default.publisher(for: UIApplication.didBecomeActiveNotification)) { _ in
            isAppActive = true
        }
        .onReceive(NotificationCenter.default.publisher(for: UIApplication.willResignActiveNotification)) { _ in
            isAppActive = false
            authManager.logout()
        }
    }
    
    private func addNumber(_ number: Int) {
        if pinCode.count < 4 {
            pinCode += String(number)
        }
    }
    
    private func deleteNumber() {
        if !pinCode.isEmpty {
            pinCode.removeLast()
        }
    }
    
    private func showError(_ message: String) {
        errorMessage = message
        showingError = true
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            showingError = false
        }
    }
}

struct NumberButton: View {
    let number: Int
    let action: (Int) -> Void
    @EnvironmentObject var theme: ThemeManager
    
    var body: some View {
        Button(action: { action(number) }) {
            Text("\(number)")
                .font(.title)
                .fontWeight(.medium)
                .foregroundColor(theme.textColor)
        }
        .frame(width: 60, height: 60)
        .background(theme.cardBackground)
        .cornerRadius(30)
    }
}

#Preview {
    LockScreenView()
        .environmentObject(ThemeManager())
}
