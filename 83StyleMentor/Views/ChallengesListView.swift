//
//  ChallengesListView.swift
//  83StyleMentor
//

import SwiftUI

struct ChallengesListView: View {
    @EnvironmentObject var progressStore: ProgressStore

    private var challenges: [MentorChallenge] {
        ChallengesData.allChallenges.map { c in
            var copy = c
            copy.isCompleted = progressStore.isChallengeCompleted(id: c.id)
            return copy
        }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                GradientBackground()
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Weekly challenges from your mentors. Complete tasks and mark the challenge done.")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                            .padding(.horizontal, 20)
                            .padding(.top, 8)
                        ForEach(challenges) { challenge in
                            ChallengeCardView(
                                challenge: challenge,
                                onComplete: { progressStore.completeChallenge(id: challenge.id) }
                            )
                            .padding(.horizontal, 20)
                        }
                    }
                    .padding(.vertical, 20)
                }
            }
            .navigationTitle("Challenges")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct ChallengeCardView: View {
    let challenge: MentorChallenge
    let onComplete: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(challenge.title)
                        .font(.headline)
                        .foregroundColor(AppColors.accentDeep)
                    Text("\(challenge.durationDays) days")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                Spacer()
                if challenge.isCompleted {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(AppColors.accent)
                } else {
                    Button("Complete", action: onComplete)
                        .font(.caption)
                        .foregroundColor(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(AppGradients.accent)
                        .clipShape(Capsule())
                }
            }
            Text(challenge.description)
                .font(.subheadline)
                .foregroundColor(.black)
            VStack(alignment: .leading, spacing: 6) {
                ForEach(Array(challenge.tasks.enumerated()), id: \.offset) { _, task in
                    HStack(alignment: .top, spacing: 8) {
                        Image(systemName: "circle.fill")
                            .font(.system(size: 6))
                            .foregroundColor(AppColors.accent)
                        Text(task)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(AppGradients.card)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(AppColors.accent.opacity(0.15), lineWidth: 1)
                )
                .shadow(color: AppGradients.shadowTint, radius: 10)
        )
    }
}

#Preview {
    ChallengesListView()
        .environmentObject(ProgressStore())
}
