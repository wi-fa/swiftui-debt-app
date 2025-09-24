//
//  klary_appApp.swift
//  klary-app
//
//  Created by William Falk on 9/22/25.
//

import SwiftUI

@main
struct klary_appApp: App {
    @StateObject private var theme = ThemeManager()
    @State private var isOnboardingComplete = false
    @State private var isAuthenticated = false
    
    var body: some Scene {
        WindowGroup {
            Group {
                if !isOnboardingComplete {
                    OnboardingView(isOnboardingComplete: $isOnboardingComplete)
                        .environmentObject(theme)
                } else if !isAuthenticated {
                    LockScreenView()
                        .environmentObject(theme)
                        .onReceive(NotificationCenter.default.publisher(for: .init("AuthenticationSuccess"))) { _ in
                            isAuthenticated = true
                        }
                } else {
                    ContentView()
                        .environmentObject(theme)
                }
            }
            .onAppear {
                checkOnboardingStatus()
            }
        }
    }
    
    private func checkOnboardingStatus() {
        isOnboardingComplete = UserDefaults.standard.bool(forKey: "isOnboardingComplete")
    }
}
