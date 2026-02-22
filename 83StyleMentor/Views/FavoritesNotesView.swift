//
//  FavoritesNotesView.swift
//  83StyleMentor
//

import SwiftUI

struct FavoritesNotesView: View {
    @EnvironmentObject var progressStore: ProgressStore

    private var favoriteLessons: [(Lesson, Mentor)] {
        let lessons = LessonsData.allLessons
        let mentors = MentorsData.allMentors(progress: progressStore.progress)
        return progressStore.progress.favoriteLessonIds.compactMap { idStr in
            guard let uuid = UUID(uuidString: idStr),
                  let lesson = lessons.first(where: { $0.id == uuid }),
                  let mentor = mentors.first(where: { $0.id == lesson.mentorID }) else { return nil }
            return (lesson, mentor)
        }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                GradientBackground()
                if favoriteLessons.isEmpty {
                    VStack(spacing: 16) {
                        Image(systemName: "heart")
                            .font(.system(size: 48))
                            .foregroundColor(AppColors.accent.opacity(0.6))
                        Text("No favorites yet")
                            .font(.headline)
                            .foregroundColor(.black)
                        Text("Tap the heart on any lesson to add it here.")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    ScrollView {
                        LazyVStack(spacing: 12) {
                            ForEach(favoriteLessons, id: \.0.id) { lesson, mentor in
                                NavigationLink(destination: LessonView(lesson: lesson, mentor: mentor)) {
                                    HStack(spacing: 14) {
                                        MentorImageView(imageName: mentor.imageName, size: 50)
                                        VStack(alignment: .leading, spacing: 4) {
                                            Text(lesson.title)
                                                .font(.subheadline)
                                                .fontWeight(.medium)
                                                .foregroundColor(.black)
                                            if let note = progressStore.note(for: lesson.id), !note.isEmpty {
                                                Text(note)
                                                    .font(.caption)
                                                    .foregroundColor(.gray)
                                                    .lineLimit(2)
                                            } else {
                                                Text(mentor.name)
                                                    .font(.caption)
                                                    .foregroundColor(.gray)
                                            }
                                        }
                                        Spacer()
                                        Image(systemName: "chevron.right")
                                            .foregroundColor(AppColors.accent)
                                    }
                                    .padding()
                                    .background(
                                        RoundedRectangle(cornerRadius: 12)
                                            .fill(AppGradients.card)
                                            .shadow(color: AppGradients.shadowTint, radius: 6)
                                    )
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.vertical, 20)
                    }
                }
            }
            .navigationTitle("Favorites")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    FavoritesNotesView()
        .environmentObject(ProgressStore())
}
