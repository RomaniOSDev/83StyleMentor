//
//  SettingsView.swift
//  83StyleMentor
//

import SwiftUI
import StoreKit

struct SettingsView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                GradientBackground()
                List {
                    Section {
                        settingsRow(icon: "star.fill", title: "Rate us", color: AppColors.accent) {
                            rateApp()
                        }
                        settingsRow(icon: "hand.raised.fill", title: "Privacy Policy", color: AppColors.accentDeep) {
                            openURL("https://www.termsfeed.com/live/0b1d0074-7dde-40d8-8884-bd32343658c6")
                        }
                        settingsRow(icon: "doc.text.fill", title: "Terms of Use", color: AppColors.accentDeep) {
                            openURL("https://www.termsfeed.com/live/6bda4e93-f95d-48ec-a8fb-0e98ead9684f")
                        }
                    } header: {
                        Text("Legal & Support")
                            .foregroundColor(AppColors.accentDeep)
                    }
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private func settingsRow(icon: String, title: String, color: Color, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 14) {
                Image(systemName: icon)
                    .font(.system(size: 18))
                    .foregroundColor(color)
                    .frame(width: 28, alignment: .center)
                Text(title)
                    .font(.body)
                    .foregroundColor(.primary)
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .padding(.vertical, 4)
        }
        .listRowBackground(
            RoundedRectangle(cornerRadius: 12)
                .fill(AppGradients.card)
                .padding(.vertical, 4)
        )
    }

    private func openURL(_ urlString: String) {
        if let url = URL(string: urlString) {
            UIApplication.shared.open(url)
        }
    }

    private func rateApp() {
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
            SKStoreReviewController.requestReview(in: windowScene)
        }
    }
}

#Preview {
    SettingsView()
}
