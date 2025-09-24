import SwiftUI

struct HomeView: View {
    @StateObject private var debtStore = DebtStore()
    @State private var showingAddDebt = false
    @State private var showingUserProfile = false
    @EnvironmentObject var theme: ThemeManager
    
    var body: some View {
        NavigationView {
            ZStack {
                // Main background - headerBackground för hela skärmen
                theme.headerBackground
                    .ignoresSafeArea(.all, edges: .all)
                
                // Cards Section - SCROLLABLE - med backgroundColor
                ScrollView {
                    VStack(spacing: 0) {
                        // Spacer för att skapa utrymme för hero-sektionen
                        Spacer()
                            .frame(height: UIScreen.main.bounds.height * 0.65)
                        
                        // Cards Section med backgroundColor och vågig kant
                        VStack(spacing: AppTheme.padding) {
                            // Horizontal Action Cards (som Anyfin)
                            HorizontalActionCardsView(showingAddDebt: $showingAddDebt, theme: theme)
                            
                            // "Mer från oss" sektion - som Anyfin
                            VStack(spacing: 0) {
                                Text("Mer från oss")
                                    .font(AppTheme.body)
                                    .foregroundColor(theme.textColor)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding(.horizontal, AppTheme.smallPadding)
                                    .padding(.top, AppTheme.largePadding)
                                
                                VStack(spacing: 0) {
                                    // Skapa en budget
                                    MoreFromUsRow(
                                        icon: "BudgetIcon",
                                        title: "Skapa en\nbudget",
                                        theme: theme
                                    )                                
                                    
                                    // Lär dig om privatekonomi
                                    MoreFromUsRow(
                                        icon: "FinanceIcon",
                                        title: "Lär dig mer\nom privatekonomi",
                                        theme: theme
                                    )
 
                                    // Kontakta skuldrådgivare
                                    MoreFromUsRow(
                                        icon: "AdvisorIcon",
                                        title: "Kontakta våra\nskuldrådgivare idag",
                                        theme: theme
                                    )
 
                                    // Betalningsplaner
                                    MoreFromUsRow(
                                        icon: "PaymentIcon",
                                        title: "Hur fungerar en\navbetalningsplan?",
                                        theme: theme
                                    )
                                }
                                .padding(.horizontal, 0)
                                .padding(.top, AppTheme.padding)
                            }
                            .padding(.horizontal, 0)
                            
                            // Extra padding för att undvika att innehåll hamnar bakom TabView
                            Spacer()
                                .frame(height: 100) // Ger utrymme för TabView
                        }
                        .padding(.horizontal, AppTheme.smallPadding)
                        .padding(.top, AppTheme.xLargePadding)
                        // .padding(.bottom, 100) // Extra padding längst ner
                        .background(theme.backgroundColor)
                    }
                }
                .ignoresSafeArea(.all, edges: .all)
                .background(
                    // Hero Section - STICKY/FIXED - 75% av skärmen
                    VStack {
                        HeroSection(onCreatePlan: {
                            showingAddDebt = true
                        })
                        .frame(height: UIScreen.main.bounds.height * 0.75)
                        
                        Spacer()
                    }
                    .allowsHitTesting(false) // Låt scrollen gå igenom hero-sektionen
                )
            }
            .navigationBarHidden(true)
            .overlay(
                // Custom navigation bar overlay
                VStack {
                    HStack {
                        // Logo - olika för dark/light theme
                        Image(theme.isDarkMode ? "LogoDark" : "Logo")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(height: 32)
                        
                        Spacer()
                        
                        HStack{
                        Button(action: {
                            showingUserProfile = true
                        })   {
                            Image(systemName: "questionmark.circle")
                                .font(.title2)
                                .foregroundColor(theme.iconColor)
                        } 
                            // User icon
                        Button(action: {
                            showingUserProfile = true
                        }) {
                            Image(systemName: "person")
                                .font(.title2)
                                .foregroundColor(theme.iconColor)
                        }
                        }
                    }
                    .padding(.horizontal, AppTheme.padding)
                    Spacer()
                }
            )
        }
        .sheet(isPresented: $showingAddDebt) {
            SimpleAddDebtModalView(debtStore: debtStore)
        }
        .sheet(isPresented: $showingUserProfile) {
            UserProfileModalView()
        }
    }
}

struct HorizontalActionCardsView: View {
    @Binding var showingAddDebt: Bool
    @ObservedObject var theme: ThemeManager
    
    var body: some View {
        VStack(spacing: AppTheme.padding) {
            Text("Snabbåtgärder")
                .font(AppTheme.body)    
                .foregroundColor(theme.textColor)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, AppTheme.smallPadding)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: AppTheme.smallPadding) {
                    HorizontalActionCard(
                        title: "Lägg till skuld",
                        icon: "plus",
                        color: theme.secondaryTextColor,
                        action: { showingAddDebt = true },
                        theme: theme
                    )
                    
                    HorizontalActionCard(
                        title: "Se alla skulder",
                        icon: "list.bullet",
                        color: theme.iconColor,
                        action: { /* Navigate to debt list */ },
                        theme: theme
                    )
                    
                    HorizontalActionCard(
                        title: "Betalningsplan",
                        icon: "calendar",
                        color: theme.iconColor,
                        action: { /* Navigate to payment plan */ },
                        theme: theme
                    )
                    
                    HorizontalActionCard(
                        title: "Kreditkort",
                        icon: "creditcard",
                        color: theme.iconColor,
                        action: { /* Navigate to credit card */ },
                        theme: theme
                    )
                    
                }
                .padding(.horizontal, 0) // Samma padding som "Snabbåtgärder"
            }
        }
    }
}

struct HorizontalActionCard: View {
    let title: String
    let icon: String
    let color: Color
    let action: () -> Void
    @ObservedObject var theme: ThemeManager
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: AppTheme.smallPadding) {
                Image(systemName: icon)
                    .font(.title3)
                    .foregroundColor(theme.secondaryTextColor)
                
                Text(title)
                    .font(AppTheme.caption)
                    .foregroundColor(theme.secondaryTextColor)
                    .multilineTextAlignment(.leading)
            }
            .padding(.horizontal, AppTheme.padding)
            .padding(.vertical, AppTheme.smallPadding)
            .background(theme.cardBackground)
            .cornerRadius(AppTheme.cornerRadius)
            .shadow(
                color: AppTheme.cardShadow,
                radius: AppTheme.cardShadowRadius,
                x: AppTheme.cardShadowOffset.width,
                y: AppTheme.cardShadowOffset.height
            )
        }
    }
}

struct MoreFromUsRow: View {
    let icon: String
    let title: String
    @ObservedObject var theme: ThemeManager
    @State private var isPressed = false
    
    var body: some View {
        Button(action: {
            // TODO: Implementera navigation
        }) {
            HStack(spacing: AppTheme.padding) {
                Image(icon)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 48, height: 48)
                
                Text(title)
                    .font(AppTheme.body)
                    .foregroundColor(theme.secondaryTextColor)
                    .multilineTextAlignment(.leading)
                    .lineLimit(2)
                    .frame(maxWidth: 140, alignment: .leading)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundColor(theme.textColor)
            }
            .padding(.horizontal, AppTheme.padding)
            .padding(.vertical, AppTheme.padding)
            .background(
                // Transparent som standard, färgad när tryckt
                isPressed ? theme.secondaryTextColor.opacity(0.1) : Color.clear
            )
        }
        .buttonStyle(PlainButtonStyle())
        .onLongPressGesture(minimumDuration: 0, maximumDistance: .infinity, pressing: { pressing in
            withAnimation(.easeInOut(duration: 0.1)) {
                isPressed = pressing
            }
        }, perform: {})
    }
}




#Preview {
    HomeView()
        .environmentObject(ThemeManager())
}
