//
//  LessonsSearchView.swift
//  83StyleMentor
//

import SwiftUI

struct LessonsSearchView: View {
    @EnvironmentObject var progressStore: ProgressStore
    @State private var searchText = ""
    @State private var filterMentorID: UUID?
    @State private var filterDifficulty: Lesson.Difficulty?
    @State private var filterHasQuiz = false

    private var mentors: [Mentor] {
        MentorsData.allMentors(progress: progressStore.progress)
    }

    private var allLessons: [Lesson] {
        LessonsData.allLessons
    }

    private var filteredLessons: [(Lesson, Mentor)] {
        var list = allLessons.compactMap { lesson -> (Lesson, Mentor)? in
            guard let mentor = mentors.first(where: { $0.id == lesson.mentorID }) else { return nil }
            return (lesson, mentor)
        }
        if !searchText.isEmpty {
            list = list.filter {
                $0.0.title.localizedCaseInsensitiveContains(searchText) ||
                $0.0.content.localizedCaseInsensitiveContains(searchText) ||
                $0.1.name.localizedCaseInsensitiveContains(searchText)
            }
        }
        if let mid = filterMentorID {
            list = list.filter { $0.0.mentorID == mid }
        }
        if let diff = filterDifficulty {
            list = list.filter { $0.0.difficulty == diff }
        }
        if filterHasQuiz {
            list = list.filter { $0.0.quizQuestions != nil && !($0.0.quizQuestions?.isEmpty ?? true) }
        }
        return list
    }

    var body: some View {
        NavigationStack {
            ZStack {
                GradientBackground()
                VStack(spacing: 0) {
                    searchBar
                    filterBar
                    listContent
                }
            }
            .navigationTitle("Browse lessons")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private var searchBar: some View {
        HStack(spacing: 8) {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.gray)
            TextField("Search lessons or mentors", text: $searchText)
        }
        .padding(12)
        .background(Color.gray.opacity(0.12))
        .cornerRadius(10)
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
    }

    private var filterBar: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                Text("Mentor:")
                    .font(.caption)
                    .foregroundColor(.gray)
                ForEach(mentors) { mentor in
                    FilterChip(
                        title: mentor.name,
                        selected: filterMentorID == mentor.id
                    ) {
                        filterMentorID = filterMentorID == mentor.id ? nil : mentor.id
                    }
                }
                Text("Difficulty:")
                    .font(.caption)
                    .foregroundColor(.gray)
                    .padding(.leading, 8)
                ForEach(Lesson.Difficulty.allCases, id: \.self) { diff in
                    FilterChip(
                        title: diff.rawValue.capitalized,
                        selected: filterDifficulty == diff
                    ) {
                        filterDifficulty = filterDifficulty == diff ? nil : diff
                    }
                }
                FilterChip(title: "Has quiz", selected: filterHasQuiz) {
                    filterHasQuiz.toggle()
                }
            }
            .padding(.horizontal, 20)
        }
        .padding(.bottom, 8)
    }

    private var listContent: some View {
        ScrollView {
            LazyVStack(spacing: 12) {
                ForEach(filteredLessons, id: \.0.id) { lesson, mentor in
                    NavigationLink(destination: LessonView(lesson: lesson, mentor: mentor)) {
                        HStack(spacing: 14) {
                            MentorImageView(imageName: mentor.imageName, size: 50)
                            VStack(alignment: .leading, spacing: 4) {
                                Text(lesson.title)
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                    .foregroundColor(.black)
                                Text("\(mentor.name) · \(lesson.estimatedTime) min · \(lesson.difficulty.rawValue)")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                            Spacer()
                            if progressStore.progress.completedLessons[lesson.id] == true {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundColor(AppColors.accent)
                            }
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
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
        }
    }
}

#Preview {
    LessonsSearchView()
        .environmentObject(ProgressStore())
}
