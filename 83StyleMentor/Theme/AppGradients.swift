//
//  AppGradients.swift
//  83StyleMentor
//

import SwiftUI

enum AppGradients {
    /// Soft background: white → very light aqua (volume, depth)
    static let background = LinearGradient(
        colors: [
            Color(hex: "FFFFFF"),
            Color(hex: "F0FAFF"),
            Color(hex: "E8F7FC")
        ],
        startPoint: .top,
        endPoint: .bottom
    )

    /// Accent gradient: aqua → deep blue (buttons, progress, highlights)
    static let accent = LinearGradient(
        colors: [AppColors.accent, AppColors.accentDeep],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    /// Card surface: white with soft top highlight (volume)
    static let card = LinearGradient(
        colors: [
            Color(hex: "FFFFFF"),
            Color(hex: "FAFDFF")
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    /// Hero / header: subtle tint from top
    static let hero = LinearGradient(
        colors: [
            Color(hex: "E8F7FC").opacity(0.6),
            Color.clear
        ],
        startPoint: .top,
        endPoint: .center
    )

    /// Soft shadow tint for depth
    static let shadowTint = Color(hex: "02AFEF").opacity(0.08)
}

/// Full-screen gradient background for all main screens
struct GradientBackground: View {
    var body: some View {
        ZStack {
            AppGradients.background
                .ignoresSafeArea()
        }
    }
}
