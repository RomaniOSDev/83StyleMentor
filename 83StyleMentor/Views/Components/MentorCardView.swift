//
//  MentorCardView.swift
//  83StyleMentor
//

import SwiftUI

struct MentorCardView: View {
    let mentor: Mentor

    private var progressValue: Double {
        mentor.totalLessons > 0 ? Double(mentor.completedLessons) / Double(mentor.totalLessons) : 0
    }

    var body: some View {
        NavigationLink(destination: MentorDetailView(mentor: mentor)) {
            VStack(spacing: 0) {
                ZStack(alignment: .topTrailing) {
                    MentorImageView(imageName: mentor.imageName, size: 88)
                        .overlay(
                            Circle()
                                .stroke(
                                    mentor.isCompleted
                                        ? AppColors.accent
                                        : Color.gray.opacity(0.25),
                                    lineWidth: 2.5
                                )
                        )
                        .padding(.top, 16)
                    if mentor.totalLessons > 0 {
                        Text("\(mentor.completedLessons)/\(mentor.totalLessons)")
                            .font(.system(size: 10, weight: .semibold))
                            .foregroundColor(.white)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 3)
                            .background(Capsule().fill(AppGradients.accent))
                            .offset(x: -4, y: 12)
                    }
                }
                VStack(spacing: 6) {
                    Text(mentor.name)
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(.black)
                        .lineLimit(1)
                    Text(mentor.specialization)
                        .font(.system(size: 11, weight: .medium))
                        .foregroundColor(AppColors.accentDeep)
                        .multilineTextAlignment(.center)
                        .lineLimit(2)
                }
                .padding(.horizontal, 8)
                .padding(.top, 10)
                ProgressView(value: progressValue)
                    .progressViewStyle(LinearProgressViewStyle(tint: AppColors.accent))
                    .frame(height: 4)
                    .padding(.horizontal, 16)
                    .padding(.top, 10)
                    .padding(.bottom, 16)
            }
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(AppGradients.card)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(mentor.isCompleted ? AppColors.accent.opacity(0.4) : Color.white.opacity(0.8), lineWidth: 1.5)
                    )
                    .shadow(color: AppGradients.shadowTint, radius: 14, x: 0, y: 6)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    let mentor = Mentor(
        id: UUID(),
        name: "Sophia",
        imageName: "girl1",
        specialization: "Color Alchemy",
        bio: "Bio",
        colorHex: "02AFEF",
        progress: 0.5,
        isUnlocked: true,
        completedLessons: 1,
        totalLessons: 3,
        tagline: "Tagline"
    )
    return MentorCardView(mentor: mentor)
        .padding()
        .background(AppColors.background)
}
