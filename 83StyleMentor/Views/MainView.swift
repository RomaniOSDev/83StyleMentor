//
//  MainView.swift
//  83StyleMentor
//

import SwiftUI

struct MainView: View {
    @EnvironmentObject var progressStore: ProgressStore

    private var mentors: [Mentor] {
        MentorsData.allMentors(progress: progressStore.progress)
    }

    private var overallProgress: Double {
        let total = mentors.reduce(0) { $0 + $1.totalLessons }
        let completed = mentors.reduce(0) { $0 + $1.completedLessons }
        guard total > 0 else { return 0 }
        return Double(completed) / Double(total)
    }

    var body: some View {
        NavigationStack {
            ZStack {
                GradientBackground()
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 0) {
                        heroSection
                        progressSection
                        quickLinksSection
                        mentorsSection
                        recommendationsSection
                    }
                }
            }
            .navigationBarHidden(true)
        }
    }

    // MARK: - Hero
    private var heroSection: some View {
        ZStack(alignment: .leading) {
            AppGradients.hero
                .frame(height: 140)
                .clipped()
            VStack(alignment: .leading, spacing: 6) {
                Text("Learn style.")
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .foregroundColor(.black)
                Text("Find yours.")
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .foregroundColor(AppColors.accentDeep)
            }
            .padding(.horizontal, 24)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.top, 20)
        .padding(.bottom, 8)
    }

    // MARK: - Progress
    private var progressSection: some View {
        VStack(spacing: 16) {
            ZStack {
                Circle()
                    .stroke(Color.gray.opacity(0.15), lineWidth: 14)
                Circle()
                    .trim(from: 0, to: min(overallProgress, 1))
                    .stroke(
                        AppGradients.accent,
                        style: StrokeStyle(lineWidth: 14, lineCap: .round)
                    )
                    .rotationEffect(.degrees(-90))
                    .animation(.easeInOut(duration: 0.6), value: overallProgress)
                VStack(spacing: 2) {
                    Text("\(Int(overallProgress * 100))%")
                        .font(.system(size: 32, weight: .bold, design: .rounded))
                        .foregroundColor(AppColors.accentDeep)
                    Text("complete")
                        .font(.system(size: 13, weight: .medium))
                        .foregroundColor(.gray)
                }
            }
            .frame(width: 140, height: 140)
            if overallProgress > 0 && overallProgress < 1 {
                Text("You're on your way")
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
        }
        .padding(.vertical, 28)
    }

    // MARK: - Quick links
    private var quickLinksSection: some View {
        HStack(spacing: 12) {
            NavigationLink(destination: LessonsSearchView()) {
                quickLink(icon: "magnifyingglass", title: "Browse")
            }
            NavigationLink(destination: AchievementsView()) {
                quickLink(icon: "star.fill", title: "Achievements")
            }
            NavigationLink(destination: FavoritesNotesView()) {
                quickLink(icon: "heart.fill", title: "Favorites")
            }
        }
        .padding(.horizontal, 24)
        .padding(.bottom, 28)
    }

    private func quickLink(icon: String, title: String) -> some View {
        VStack(spacing: 10) {
            Image(systemName: icon)
                .font(.system(size: 22, weight: .semibold))
                .foregroundColor(AppColors.accent)
                .frame(width: 32, height: 32)
            Text(title)
                .font(.system(size: 13, weight: .semibold))
                .foregroundColor(AppColors.accentDeep)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
        .padding(.horizontal, 8)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(.ultraThinMaterial)
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .fill(AppGradients.card)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(AppColors.accent.opacity(0.25), lineWidth: 1)
                )
                .shadow(color: AppGradients.shadowTint, radius: 12, x: 0, y: 4)
        )
        .buttonStyle(ScaleButtonStyle())
    }

    // MARK: - Mentors
    private var mentorsSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("Your mentors")
                    .font(.system(size: 20, weight: .bold, design: .rounded))
                    .foregroundColor(.black)
                Spacer()
            }
            .padding(.horizontal, 24)

            LazyVGrid(columns: [GridItem(.flexible(), spacing: 14), GridItem(.flexible(), spacing: 14)], spacing: 14) {
                ForEach(mentors) { mentor in
                    MentorCardView(mentor: mentor)
                }
            }
            .padding(.horizontal, 24)
        }
        .padding(.bottom, 24)
    }

    // MARK: - Recommendations
    private var recommendationsSection: some View {
        RecommendationsView(
            mentors: mentors,
            lessons: LessonsData.allLessons,
            progress: progressStore.progress
        )
    }
}

// MARK: - Button style
private struct ScaleButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.97 : 1)
            .animation(.easeInOut(duration: 0.2), value: configuration.isPressed)
    }
}

#Preview {
    MainView()
        .environmentObject(ProgressStore())
}
