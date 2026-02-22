//
//  AchievementsView.swift
//  83StyleMentor
//

import SwiftUI

struct AchievementsView: View {
    @EnvironmentObject var progressStore: ProgressStore

    var body: some View {
        NavigationStack {
            ZStack {
                GradientBackground()
                ScrollView {
                    VStack(spacing: 24) {
                        levelSection
                        achievementsSection
                    }
                    .padding(.vertical, 20)
                }
            }
            .navigationTitle("Achievements")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private var levelSection: some View {
        VStack(spacing: 12) {
            Text("Your level")
                .font(.headline)
                .foregroundColor(AppColors.accentDeep)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 20)
            let level = progressStore.currentLevel
            HStack(spacing: 16) {
                Image(systemName: "star.circle.fill")
                    .font(.system(size: 44))
                    .foregroundColor(AppColors.accent)
                VStack(alignment: .leading, spacing: 4) {
                    Text(level.title)
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.black)
                    Text("\(progressStore.progress.achievementPoints) points")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                Spacer()
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(AppGradients.card)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(AppColors.accent.opacity(0.2), lineWidth: 1)
                    )
                    .shadow(color: AppGradients.shadowTint, radius: 10)
            )
            .padding(.horizontal, 20)
            levelProgressBar
                .padding(.horizontal, 20)
        }
    }

    private var levelProgressBar: some View {
        let level = progressStore.currentLevel
        let current = progressStore.progress.achievementPoints
        let nextLevel = AchievementLevel.allCases.first { $0.requiredPoints > current }
        let nextPoints = nextLevel?.requiredPoints ?? level.requiredPoints
        let range = nextPoints - level.requiredPoints
        let progress = range > 0 ? Double(current - level.requiredPoints) / Double(range) : 1.0
        return VStack(alignment: .leading, spacing: 6) {
            if let next = nextLevel {
                Text("Next: \(next.title)")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            ProgressView(value: progress)
                .progressViewStyle(LinearProgressViewStyle(tint: AppColors.accent))
        }
    }

    private var achievementsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Badges")
                .font(.headline)
                .foregroundColor(AppColors.accentDeep)
                .padding(.horizontal, 20)
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 160))], spacing: 12) {
                ForEach(AchievementsData.allAchievements) { achievement in
                    let unlocked = progressStore.isAchievementUnlocked(id: achievement.id)
                    AchievementBadgeView(achievement: achievement, unlocked: unlocked)
                }
            }
            .padding(.horizontal, 20)
        }
    }
}

struct AchievementBadgeView: View {
    let achievement: Achievement
    let unlocked: Bool

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: achievement.iconName)
                .font(.system(size: 28))
                .foregroundColor(unlocked ? AppColors.accent : .gray.opacity(0.5))
            Text(achievement.title)
                .font(.caption)
                .fontWeight(.medium)
                .foregroundColor(unlocked ? .black : .gray)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(AppGradients.card)
                .shadow(color: AppGradients.shadowTint, radius: 6)
        )
        .opacity(unlocked ? 1 : 0.7)
    }
}

#Preview {
    AchievementsView()
        .environmentObject(ProgressStore())
}
