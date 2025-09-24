//
//  ContentView.swift
//  klary-app
//
//  Created by William Falk on 9/22/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var theme = ThemeManager()
    
    var body: some View {
        TabView {
            HomeView()
                .environmentObject(theme)
                .tabItem {
                    Image(systemName: "house")
                    Text("Hem")
                }
            
            MyDebtView()
                .environmentObject(theme)
                .tabItem {
                    Image(systemName: "creditcard")
                    Text("Mina Skulder")
                }
        }
        .accentColor(theme.iconColor)
        .background(theme.backgroundColor)
        .preferredColorScheme(theme.isDarkMode ? .dark : .light)
        .onAppear {
            // Ta bort genomskinlighet från TabView
            let appearance = UITabBarAppearance()
            appearance.configureWithOpaqueBackground()
            appearance.backgroundColor = UIColor(theme.backgroundColor)
            UITabBar.appearance().standardAppearance = appearance
            UITabBar.appearance().scrollEdgeAppearance = appearance
        }
    }
}

#Preview {
    ContentView()
}
