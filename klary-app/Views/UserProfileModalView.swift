import SwiftUI

struct UserProfileModalView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var theme: ThemeManager
    @State private var selectedTab = 0
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Tab Selector
                Picker("Tab", selection: $selectedTab) {
                    Text("Profil").tag(0)
                    Text("App Settings").tag(1)
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding()
                .background(theme.cardBackground)
                
                // Content
                TabView(selection: $selectedTab) {
                    // Profile Tab
                    ProfileTabView()
                        .tag(0)
                    
                    // App Settings Tab
                    AppSettingsTabView()
                        .tag(1)
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
            }
            .themedBackground(theme)
            .navigationTitle("Inställningar")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Klar") {
                        dismiss()
                    }
                    .foregroundColor(theme.iconColor)
                }
            }
        }
    }
}

struct ProfileTabView: View {
    @EnvironmentObject var theme: ThemeManager
    @State private var name = ""
    @State private var email = ""
    @State private var phone = ""
    
    var body: some View {
        ScrollView {
            VStack(spacing: AppTheme.largePadding) {
                // Profile Header
                VStack(spacing: AppTheme.padding) {
                    Image(systemName: "person.circle.fill")
                        .font(.system(size: 80))
                        .foregroundColor(theme.primaryColor)
                    
                    Text("Din Profil")
                        .font(AppTheme.title)
                        .foregroundColor(theme.textColor)
                }
                .padding(.top, AppTheme.largePadding)
                
                // Form Fields
                VStack(spacing: AppTheme.padding) {
                    VStack(alignment: .leading, spacing: AppTheme.smallPadding) {
                        Text("Namn")
                            .font(AppTheme.headline)
                            .foregroundColor(theme.textColor)
                        
                        TextField("Ditt namn", text: $name)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .background(theme.cardBackground)
                    }
                    
                    VStack(alignment: .leading, spacing: AppTheme.smallPadding) {
                        Text("E-post")
                            .font(AppTheme.headline)
                            .foregroundColor(theme.textColor)
                        
                        TextField("Din e-post", text: $email)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .background(theme.cardBackground)
                            .keyboardType(.emailAddress)
                    }
                    
                    VStack(alignment: .leading, spacing: AppTheme.smallPadding) {
                        Text("Telefon")
                            .font(AppTheme.headline)
                            .foregroundColor(theme.textColor)
                        
                        TextField("Ditt telefonnummer", text: $phone)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .background(theme.cardBackground)
                            .keyboardType(.phonePad)
                    }
                }
                .padding(.horizontal, AppTheme.padding)
                
                // Save Button
                ThemedButton(
                    title: "Spara Ändringar",
                    action: {
                        saveUserData()
                    },
                    style: .primary,
                    theme: theme
                )
                .padding(.horizontal, AppTheme.padding)
                
                Spacer(minLength: 100)
            }
        }
        .themedBackground(theme)
        .onAppear {
            loadUserData()
        }
    }
    
    private func loadUserData() {
        guard let data = UserDefaults.standard.data(forKey: "userData"),
              let userData = try? JSONDecoder().decode(UserData.self, from: data) else {
            // Fallback values if no user data found
            name = "Användare"
            email = "user@example.com"
            return
        }
        
        name = userData.name
        email = userData.email
    }
    
    private func saveUserData() {
        guard let data = UserDefaults.standard.data(forKey: "userData"),
              var userData = try? JSONDecoder().decode(UserData.self, from: data) else {
            return
        }
        
        // Update user data with new values
        userData = UserData(
            name: name,
            email: email,
            pinCode: userData.pinCode,
            useBiometric: userData.useBiometric
        )
        
        // Save back to UserDefaults
        if let encoded = try? JSONEncoder().encode(userData) {
            UserDefaults.standard.set(encoded, forKey: "userData")
        }
    }
}

struct AppSettingsTabView: View {
    @EnvironmentObject var theme: ThemeManager
    
    var body: some View {
        ScrollView {
            VStack(spacing: AppTheme.largePadding) {
                // Settings Header
                VStack(spacing: AppTheme.padding) {
                    Image(systemName: "gearshape.fill")
                        .font(.system(size: 60))
                        .foregroundColor(theme.primaryColor)
                    
                    Text("App Inställningar")
                        .font(AppTheme.title)
                        .foregroundColor(theme.textColor)
                }
                .padding(.top, AppTheme.largePadding)
                
                // Settings Options
                VStack(spacing: AppTheme.padding) {
                    // Theme Toggle
                    VStack(alignment: .leading, spacing: AppTheme.smallPadding) {
                        Text("Utseende")
                            .font(AppTheme.headline)
                            .foregroundColor(theme.textColor)
                        
                        HStack {
                            Text("Mörkt tema")
                                .font(AppTheme.body)
                                .foregroundColor(theme.textColor)
                            
                            Spacer()
                            
                            Button(action: {
                                withAnimation(.easeInOut(duration: 0.3)) {
                                    theme.isDarkMode.toggle()
                                }
                            }) {
                                Image(systemName: theme.isDarkMode ? "moon.fill" : "sun.max.fill")
                                    .font(.title2)
                                    .foregroundColor(theme.iconColor)
                            }
                        }
                        .padding()
                        .background(theme.cardBackground)
                        .cornerRadius(AppTheme.cornerRadius)
                    }
                    
                    // Notifications
                    VStack(alignment: .leading, spacing: AppTheme.smallPadding) {
                        Text("Notifikationer")
                            .font(AppTheme.headline)
                            .foregroundColor(theme.textColor)
                        
                        HStack {
                            Text("Påminnelser om betalningar")
                                .font(AppTheme.body)
                                .foregroundColor(theme.textColor)
                            
                            Spacer()
                            
                            Toggle("", isOn: .constant(true))
                                .toggleStyle(SwitchToggleStyle(tint: theme.primaryColor))
                        }
                        .padding()
                        .background(theme.cardBackground)
                        .cornerRadius(AppTheme.cornerRadius)
                    }
                    
                    // Currency
                    VStack(alignment: .leading, spacing: AppTheme.smallPadding) {
                        Text("Valuta")
                            .font(AppTheme.headline)
                            .foregroundColor(theme.textColor)
                        
                        HStack {
                            Text("SEK (Svenska Kronor)")
                                .font(AppTheme.body)
                                .foregroundColor(theme.textColor)
                            
                            Spacer()
                            
                            Image(systemName: "chevron.right")
                                .foregroundColor(theme.secondaryTextColor)
                        }
                        .padding()
                        .background(theme.cardBackground)
                        .cornerRadius(AppTheme.cornerRadius)
                    }
                }
                .padding(.horizontal, AppTheme.padding)
                
                Spacer(minLength: 100)
            }
        }
        .themedBackground(theme)
    }
}

#Preview {
    UserProfileModalView()
        .environmentObject(ThemeManager())
}
