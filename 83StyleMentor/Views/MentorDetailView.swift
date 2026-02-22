//
//  MentorDetailView.swift
//  83StyleMentor
//

import SwiftUI

struct MentorDetailView: View {
    let mentor: Mentor
    @EnvironmentObject var progressStore: ProgressStore
    @State private var selectedTab = 0

    private var lessons: [Lesson] {
        LessonsData.allLessons.filter { $0.mentorID == mentor.id }
    }

    var body: some View {
        ZStack {
            GradientBackground()
            TabView(selection: $selectedTab) {
                profileTab.tag(0)
                lessonsTab.tag(1)
            }
            .tabViewStyle(.page(indexDisplayMode: .automatic))
        }
        .navigationTitle(mentor.name)
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            progressStore.setCurrentMentor(mentor.id)
        }
    }

    private var profileTab: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                MentorImageView(imageName: mentor.imageName, size: 160)
                    .overlay(
                        Circle()
                            .stroke(Color(hex: mentor.colorHex), lineWidth: 4)
                    )
                    .frame(maxWidth: .infinity)
                    .padding(.top, 20)
                VStack(alignment: .leading, spacing: 8) {
                    Text(mentor.specialization)
                        .font(.headline)
                        .foregroundColor(AppColors.accentDeep)
                    Text(mentor.bio)
                        .font(.body)
                        .foregroundColor(.gray)
                    Text(mentor.tagline)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .padding(.horizontal, 20)
                ProgressView(value: mentor.totalLessons > 0 ? Double(mentor.completedLessons) / Double(mentor.totalLessons) : 0)
                    .progressViewStyle(LinearProgressViewStyle(tint: AppColors.accent))
                    .padding(.horizontal, 20)
                Text("\(mentor.completedLessons)/\(mentor.totalLessons) lessons")
                    .font(.caption)
                    .foregroundColor(.gray)
                    .padding(.horizontal, 20)
                Spacer(minLength: 40)
            }
        }
    }

    private var lessonsTab: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                Text("Lessons")
                    .font(.headline)
                    .foregroundColor(AppColors.accentDeep)
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                ForEach(lessons) { lesson in
                    let isCompleted = progressStore.progress.completedLessons[lesson.id] == true
                    NavigationLink(destination: LessonView(lesson: lesson, mentor: mentor)) {
                        HStack(spacing: 14) {
                            Image(systemName: isCompleted ? "checkmark.circle.fill" : "circle")
                                .foregroundColor(isCompleted ? AppColors.accent : .gray)
                            VStack(alignment: .leading, spacing: 4) {
                                Text(lesson.title)
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                    .foregroundColor(.black)
                                Text("\(lesson.estimatedTime) min · \(lesson.difficulty.rawValue.capitalized)")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.caption)
                                .foregroundColor(AppColors.accent)
                        }
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(AppGradients.card)
                                .shadow(color: AppGradients.shadowTint, radius: 6)
                        )
                        .padding(.horizontal, 20)
                    }
                    .buttonStyle(PlainButtonStyle())
                }
                Spacer(minLength: 40)
            }
        }
    }
}

#Preview {
    NavigationStack {
        MentorDetailView(mentor: Mentor(
            id: UUID(),
            name: "Sophia",
            imageName: "girl1",
            specialization: "Color Alchemy",
            bio: "Former artist, now color consultant.",
            colorHex: "02AFEF",
            progress: 0.33,
            isUnlocked: true,
            completedLessons: 1,
            totalLessons: 3,
            tagline: "Color types and harmony."
        ))
        .environmentObject(ProgressStore())
    }
}
