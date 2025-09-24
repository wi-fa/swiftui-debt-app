import SwiftUI
import LocalAuthentication

struct OnboardingView: View {
    @State private var currentStep = 0
    @State private var name = ""
    @State private var email = ""
    @State private var pinCode = ""
    @State private var confirmPinCode = ""
    @State private var showingPinMismatch = false
    @State private var isBiometricAvailable = false
    @State private var biometricType: LABiometryType = .none
    @State private var useBiometric = false
    
    @EnvironmentObject var theme: ThemeManager
    @Binding var isOnboardingComplete: Bool
    
    var body: some View {
        ZStack {
            theme.headerBackground
                .ignoresSafeArea(.all, edges: .all)
            
            VStack(spacing: 0) {
                // Progress indicator
                HStack {
                    ForEach(0..<4, id: \.self) { index in
                        Circle()
                            .fill(index <= currentStep ? theme.accentColor : theme.secondaryTextColor.opacity(0.3))
                            .frame(width: 8, height: 8)
                    }
                }
                .padding(.top, 50)
                .padding(.bottom, 30)
                
                // Content
                TabView(selection: $currentStep) {
                    // Step 1: Welcome
                    WelcomeStepView(theme: theme)
                        .tag(0)
                    
                    // Step 2: Personal Info
                    PersonalInfoStepView(name: $name, email: $email, theme: theme)
                        .tag(1)
                    
                    // Step 3: Security
                    SecurityStepView(
                        pinCode: $pinCode,
                        confirmPinCode: $confirmPinCode,
                        useBiometric: $useBiometric,
                        isBiometricAvailable: isBiometricAvailable,
                        biometricType: biometricType,
                        showingPinMismatch: $showingPinMismatch,
                        theme: theme
                    )
                    .tag(2)
                    
                    // Step 4: Complete
                    CompleteStepView(theme: theme)
                        .tag(3)
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                .animation(.easeInOut, value: currentStep)
                
                // Navigation buttons
                HStack {
                    if currentStep > 0 {
                        Button("Tillbaka") {
                            withAnimation {
                                currentStep -= 1
                            }
                        }
                        .foregroundColor(theme.secondaryTextColor)
                    }
                    
                    Spacer()
                    
                    Button(currentStep == 3 ? "Kom igång" : "Nästa") {
                        handleNextStep()
                    }
                    .foregroundColor(theme.textColor)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 12)
                    .background(theme.accentColor)
                    .cornerRadius(25)
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 50)
            }
        }
        .onAppear {
            checkBiometricAvailability()
        }
    }
    
    private func handleNextStep() {
        if currentStep < 3 {
            withAnimation {
                currentStep += 1
            }
        } else {
            // Complete onboarding
            completeOnboarding()
        }
    }
    
    private func completeOnboarding() {
        // Save user data
        let userData = UserData(
            name: name,
            email: email,
            pinCode: pinCode,
            useBiometric: useBiometric
        )
        
        UserDefaults.standard.set(try? JSONEncoder().encode(userData), forKey: "userData")
        UserDefaults.standard.set(true, forKey: "isOnboardingComplete")
        
        isOnboardingComplete = true
    }
    
    private func checkBiometricAvailability() {
        let context = LAContext()
        var error: NSError?
        
        if context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error) {
            isBiometricAvailable = true
            biometricType = context.biometryType
        }
    }
}

// MARK: - Step Views

struct WelcomeStepView: View {
    let theme: ThemeManager
    
    var body: some View {
        VStack(spacing: 30) {
            Image("HeroImage")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(maxWidth: 200, maxHeight: 200)
            
            VStack(spacing: 16) {
                Text("Välkommen till KLARY")
                    .font(AppTheme.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(theme.textColor)
                    .multilineTextAlignment(.center)
                
                Text("Din personliga skuldsanerings-assistent")
                    .font(AppTheme.body)
                    .foregroundColor(theme.secondaryTextColor)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 20)
            }
        }
        .padding(.horizontal, 20)
    }
}

struct PersonalInfoStepView: View {
    @Binding var name: String
    @Binding var email: String
    let theme: ThemeManager
    
    var body: some View {
        VStack(spacing: 30) {
            VStack(spacing: 16) {
                Text("Berätta om dig")
                    .font(AppTheme.title)
                    .fontWeight(.bold)
                    .foregroundColor(theme.textColor)
                
                Text("Vi behöver lite grundläggande information för att skapa din personliga plan")
                    .font(AppTheme.body)
                    .foregroundColor(theme.secondaryTextColor)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 20)
            }
            
            VStack(spacing: 20) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Namn")
                        .font(AppTheme.caption)
                        .foregroundColor(theme.textColor)
                    
                    TextField("Ditt namn", text: $name)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .background(theme.cardBackground)
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("E-post")
                        .font(AppTheme.caption)
                        .foregroundColor(theme.textColor)
                    
                    TextField("din@email.com", text: $email)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .keyboardType(.emailAddress)
                        .background(theme.cardBackground)
                }
            }
            .padding(.horizontal, 20)
        }
    }
}

struct SecurityStepView: View {
    @Binding var pinCode: String
    @Binding var confirmPinCode: String
    @Binding var useBiometric: Bool
    let isBiometricAvailable: Bool
    let biometricType: LABiometryType
    @Binding var showingPinMismatch: Bool
    let theme: ThemeManager
    
    var body: some View {
        VStack(spacing: 30) {
            VStack(spacing: 16) {
                Text("Säkerhet")
                    .font(AppTheme.title)
                    .fontWeight(.bold)
                    .foregroundColor(theme.textColor)
                
                Text("Skapa en PIN-kod för att skydda din data")
                    .font(AppTheme.body)
                    .foregroundColor(theme.secondaryTextColor)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 20)
            }
            
            VStack(spacing: 20) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("PIN-kod (4 siffror)")
                        .font(AppTheme.caption)
                        .foregroundColor(theme.textColor)
                    
                    SecureField("••••", text: $pinCode)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .keyboardType(.numberPad)
                        .background(theme.cardBackground)
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("Bekräfta PIN-kod")
                        .font(AppTheme.caption)
                        .foregroundColor(theme.textColor)
                    
                    SecureField("••••", text: $confirmPinCode)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .keyboardType(.numberPad)
                        .background(theme.cardBackground)
                }
                
                if showingPinMismatch {
                    Text("PIN-koderna matchar inte")
                        .font(AppTheme.caption)
                        .foregroundColor(.red)
                }
                
                if isBiometricAvailable {
                    HStack {
                        Image(systemName: biometricType == .faceID ? "faceid" : "touchid")
                            .foregroundColor(theme.accentColor)
                        
                        Text("Använd \(biometricType == .faceID ? "Face ID" : "Touch ID") för snabbare åtkomst")
                            .font(AppTheme.caption)
                            .foregroundColor(theme.secondaryTextColor)
                        
                        Spacer()
                        
                        Toggle("", isOn: $useBiometric)
                            .toggleStyle(SwitchToggleStyle(tint: theme.accentColor))
                    }
                    .padding(.top, 10)
                }
            }
            .padding(.horizontal, 20)
        }
    }
}

struct CompleteStepView: View {
    let theme: ThemeManager
    
    var body: some View {
        VStack(spacing: 30) {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 80))
                .foregroundColor(theme.accentColor)
            
            VStack(spacing: 16) {
                Text("Klart!")
                    .font(AppTheme.title)
                    .fontWeight(.bold)
                    .foregroundColor(theme.textColor)
                
                Text("Du är nu redo att börja din skuldsaneringsresa med KLARY")
                    .font(AppTheme.body)
                    .foregroundColor(theme.secondaryTextColor)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 20)
            }
        }
        .padding(.horizontal, 20)
    }
}

// MARK: - User Data Model

struct UserData: Codable {
    let name: String
    let email: String
    let pinCode: String
    let useBiometric: Bool
}

#Preview {
    OnboardingView(isOnboardingComplete: .constant(false))
        .environmentObject(ThemeManager())
}
