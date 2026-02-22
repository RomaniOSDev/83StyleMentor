//
//  LessonView.swift
//  83StyleMentor
//

import SwiftUI

struct LessonView: View {
    let lesson: Lesson
    let mentor: Mentor
    @EnvironmentObject var progressStore: ProgressStore
    @Environment(\.dismiss) private var dismiss
    @State private var quizAnswered: [UUID: Int] = [:]
    @State private var showCompleteAlert = false
    @State private var noteText: String = ""

    private var isCompleted: Bool {
        progressStore.progress.completedLessons[lesson.id] == true
    }

    var body: some View {
        ZStack {
            GradientBackground()
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    if !lesson.imageNames.isEmpty {
                        TabView {
                            ForEach(lesson.imageNames, id: \.self) { name in
                                Image(name)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(height: 220)
                                    .clipped()
                            }
                        }
                        .tabViewStyle(.page)
                        .frame(height: 220)
                    }
                    VStack(alignment: .leading, spacing: 12) {
                        Text(lesson.title)
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(AppColors.accentDeep)
                        HStack(spacing: 8) {
                            Label("\(lesson.estimatedTime) min", systemImage: "clock")
                            Text("·")
                            Text(lesson.difficulty.rawValue.capitalized)
                        }
                        .font(.caption)
                        .foregroundColor(.gray)
                    }
                    .padding(.horizontal, 20)

                    Text(lesson.content)
                        .font(.body)
                        .foregroundColor(.black)
                        .padding(.horizontal, 20)

                    if lesson.hasInteractiveElement {
                        interactiveBanner
                            .padding(.horizontal, 20)
                    }

                    if let questions = lesson.quizQuestions, !questions.isEmpty {
                        QuizBlockView(questions: questions, quizAnswered: $quizAnswered)
                            .padding(.horizontal, 20)
                    }

                    if let assignment = lesson.practiceAssignment {
                        PracticeBlockView(assignment: assignment)
                            .padding(.horizontal, 20)
                    }

                    notesSection
                        .padding(.horizontal, 20)

                    completeButton
                        .padding(20)
                }
                .padding(.vertical, 16)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button {
                    progressStore.toggleFavorite(lessonID: lesson.id)
                } label: {
                    Image(systemName: progressStore.isFavorite(lessonID: lesson.id) ? "heart.fill" : "heart")
                        .foregroundColor(progressStore.isFavorite(lessonID: lesson.id) ? AppColors.accent : .gray)
                }
            }
        }
        .onAppear {
            noteText = progressStore.note(for: lesson.id) ?? ""
        }
        .onChange(of: noteText) { _, newValue in
            progressStore.setNote(for: lesson.id, text: newValue.isEmpty ? nil : newValue)
        }
        .alert("Lesson Complete", isPresented: $showCompleteAlert) {
            Button("OK") {
                dismiss()
            }
        } message: {
            Text("Great job! You've completed this lesson.")
        }
    }

    private var interactiveBanner: some View {
        HStack(spacing: 12) {
            Image(systemName: "wand.and.stars")
                .font(.title2)
                .foregroundColor(AppColors.accent)
            VStack(alignment: .leading, spacing: 4) {
                Text("Interactive tool")
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundColor(AppColors.accentDeep)
                Text("Use the in-app tools to practice (e.g. color wheel, silhouette builder).")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            Spacer()
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(AppColors.accent.opacity(0.1))
        )
    }

    private var completeButton: some View {
        Button {
            progressStore.completeLesson(lesson.id)
            progressStore.addAchievement(points: 10)
            showCompleteAlert = true
        } label: {
            Text(isCompleted ? "Completed" : "Mark as complete")
                .font(.headline)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(
                            isCompleted
                                ? LinearGradient(colors: [Color.gray, Color.gray], startPoint: .leading, endPoint: .trailing)
                                : LinearGradient(colors: [AppColors.accent, AppColors.accentDeep], startPoint: .leading, endPoint: .trailing)
                        )
                )
        }
        .disabled(isCompleted)
    }

    private var notesSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Notes")
                .font(.headline)
                .foregroundColor(AppColors.accentDeep)
            TextField("Add a note for this lesson...", text: $noteText, axis: .vertical)
                .textFieldStyle(.plain)
                .padding(12)
                .background(Color.gray.opacity(0.08))
                .cornerRadius(10)
                .lineLimit(3...8)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(AppGradients.card)
                .shadow(color: AppGradients.shadowTint, radius: 6)
        )
    }
}

struct QuizBlockView: View {
    let questions: [QuizQuestion]
    @Binding var quizAnswered: [UUID: Int]

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Quick quiz")
                .font(.headline)
                .foregroundColor(AppColors.accentDeep)
            ForEach(questions) { q in
                VStack(alignment: .leading, spacing: 8) {
                    Text(q.question)
                        .font(.subheadline)
                        .foregroundColor(.black)
                    ForEach(Array(q.options.enumerated()), id: \.offset) { index, option in
                        Button {
                            quizAnswered[q.id] = index
                        } label: {
                            HStack {
                                Image(systemName: quizAnswered[q.id] == index ? "checkmark.circle.fill" : "circle")
                                    .foregroundColor(AppColors.accent)
                                Text(option)
                                    .font(.subheadline)
                                    .foregroundColor(.black)
                                Spacer()
                            }
                            .padding(10)
                            .background(
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(quizAnswered[q.id] == index ? AppColors.accent.opacity(0.15) : Color.gray.opacity(0.08))
                            )
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(AppGradients.card)
                .shadow(color: AppGradients.shadowTint, radius: 6)
        )
    }
}

struct PracticeBlockView: View {
    let assignment: PracticeAssignment

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Practice")
                .font(.headline)
                .foregroundColor(AppColors.accentDeep)
            Text(assignment.title)
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundColor(.black)
            Text(assignment.description)
                .font(.body)
                .foregroundColor(.gray)
            if let tip = assignment.tip {
                HStack(alignment: .top, spacing: 6) {
                    Image(systemName: "lightbulb.fill")
                        .foregroundColor(AppColors.accent)
                    Text(tip)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(AppGradients.card)
                .shadow(color: AppGradients.shadowTint, radius: 6)
        )
    }
}

#Preview {
    NavigationStack {
        LessonView(
            lesson: LessonsData.sophiaLessons[0],
            mentor: Mentor(
                id: LessonsData.sophiaID,
                name: "Sophia",
                imageName: "girl1",
                specialization: "Color Alchemy",
                bio: "Bio",
                colorHex: "02AFEF",
                progress: 0,
                isUnlocked: true,
                completedLessons: 0,
                totalLessons: 3,
                tagline: "Tagline"
            )
        )
        .environmentObject(ProgressStore())
    }
}
