//
//  ContentView.swift
//  83StyleMentor
//

import SwiftUI

struct ContentView: View {
    @StateObject private var progressStore = ProgressStore()
    @StateObject private var wardrobeStore = WardrobeStore()
    @AppStorage("onboardingCompleted") private var hasCompletedOnboarding = false

    var body: some View {
        Group {
            if hasCompletedOnboarding {
                mainTabView
            } else {
                OnboardingView(hasCompletedOnboarding: $hasCompletedOnboarding)
            }
        }
    }

    private var mainTabView: some View {
        TabView {
            MainView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
            ChallengesListView()
                .tabItem {
                    Label("Challenges", systemImage: "flame.fill")
                }
            ToolsListView()
                .tabItem {
                    Label("Tools", systemImage: "wrench.and.screwdriver.fill")
                }
            WardrobeListView()
                .tabItem {
                    Label("Wardrobe", systemImage: "tshirt.fill")
                }
            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
        }
        .tint(AppColors.accent)
        .environmentObject(progressStore)
        .environmentObject(wardrobeStore)
    }
}

#Preview {
    ContentView()
}
