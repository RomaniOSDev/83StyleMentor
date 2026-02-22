//
//  RecommendationsView.swift
//  83StyleMentor
//

import SwiftUI

struct RecommendationsView: View {
    let mentors: [Mentor]
    let lessons: [Lesson]
    let progress: UserProgress

    private var nextSuggestedLesson: (Lesson, Mentor)? {
        for mentor in mentors {
            let mentorLessons = lessons.filter { $0.mentorID == mentor.id }
            if let next = mentorLessons.first(where: { progress.completedLessons[$0.id] != true }) {
                return (next, mentor)
            }
        }
        return nil
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Continue learning")
                .font(.system(size: 18, weight: .bold, design: .rounded))
                .foregroundColor(.black)
                .padding(.horizontal, 24)

            if let (lesson, mentor) = nextSuggestedLesson {
                NavigationLink(destination: LessonView(lesson: lesson, mentor: mentor)) {
                    HStack(spacing: 16) {
                        MentorImageView(imageName: mentor.imageName, size: 56)
                            .overlay(
                                RoundedRectangle(cornerRadius: 28)
                                    .stroke(AppColors.accent.opacity(0.3), lineWidth: 1)
                            )
                        VStack(alignment: .leading, spacing: 4) {
                            Text(lesson.title)
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.black)
                                .lineLimit(2)
                            Text(mentor.name)
                                .font(.system(size: 13, weight: .medium))
                                .foregroundColor(.gray)
                        }
                        Spacer()
                        Image(systemName: "arrow.right.circle.fill")
                            .font(.system(size: 28))
                            .foregroundStyle(AppColors.accent)
                    }
                    .padding(18)
                    .background(
                        RoundedRectangle(cornerRadius: 20)
                            .fill(AppGradients.card)
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .fill(
                                        LinearGradient(
                                            colors: [Color.white.opacity(0.9), AppColors.accent.opacity(0.06)],
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(AppColors.accent.opacity(0.25), lineWidth: 1)
                            )
                            .shadow(color: AppGradients.shadowTint, radius: 16, x: 0, y: 6)
                    )
                    .padding(.horizontal, 24)
                }
                .buttonStyle(PlainButtonStyle())
            } else {
                HStack(spacing: 14) {
                    Image(systemName: "checkmark.seal.fill")
                        .font(.system(size: 32))
                        .foregroundColor(AppColors.accent)
                    VStack(alignment: .leading, spacing: 4) {
                        Text("All caught up!")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.black)
                        Text("You've completed all lessons. Revisit any mentor to refresh.")
                            .font(.system(size: 13))
                            .foregroundColor(.gray)
                    }
                    Spacer()
                }
                .padding(18)
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .fill(AppGradients.card)
                        .shadow(color: AppGradients.shadowTint, radius: 12)
                )
                .padding(.horizontal, 24)
            }
        }
        .padding(.bottom, 32)
    }
}
