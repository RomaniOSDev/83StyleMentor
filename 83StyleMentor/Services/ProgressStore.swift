//
//  ProgressStore.swift
//  83StyleMentor
//

import Foundation
import Combine
import SwiftUI

final class ProgressStore: ObservableObject {
    @Published var progress: UserProgress

    private let key = "stylementor_user_progress"

    init() {
        if let data = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode(UserProgress.self, from: data) {
            progress = decoded
        } else {
            progress = UserProgress()
        }
    }

    func completeLesson(_ lessonID: UUID) {
        progress.completedLessons[lessonID] = true
        save()
    }

    func setQuizScore(_ lessonID: UUID, score: Int) {
        progress.quizScores[lessonID] = score
        save()
    }

    func addAchievement(points: Int) {
        progress.achievementPoints += points
        save()
    }

    func setStyleArchetype(_ archetype: String?) {
        progress.styleArchetype = archetype
        save()
    }

    func setCurrentMentor(_ mentorID: UUID?) {
        progress.currentMentorID = mentorID
        progress.lastOpenedAt = Date()
        save()
    }

    // MARK: - Favorites
    func toggleFavorite(lessonID: UUID) {
        let key = lessonID.uuidString
        if progress.favoriteLessonIds.contains(key) {
            progress.favoriteLessonIds.removeAll { $0 == key }
        } else {
            progress.favoriteLessonIds.append(key)
        }
        save()
    }

    func isFavorite(lessonID: UUID) -> Bool {
        progress.favoriteLessonIds.contains(lessonID.uuidString)
    }

    // MARK: - Notes
    func setNote(for lessonID: UUID, text: String?) {
        if let text = text, !text.isEmpty {
            progress.lessonNotes[lessonID.uuidString] = text
        } else {
            progress.lessonNotes.removeValue(forKey: lessonID.uuidString)
        }
        save()
    }

    func note(for lessonID: UUID) -> String? {
        progress.lessonNotes[lessonID.uuidString]
    }

    // MARK: - Challenges
    func completeChallenge(id: UUID) {
        let key = id.uuidString
        if !progress.completedChallengeIds.contains(key) {
            progress.completedChallengeIds.append(key)
            progress.achievementPoints += 15
            save()
        }
    }

    func isChallengeCompleted(id: UUID) -> Bool {
        progress.completedChallengeIds.contains(id.uuidString)
    }

    // MARK: - Achievements
    func unlockAchievement(id: String) {
        if !progress.unlockedAchievementIds.contains(id) {
            progress.unlockedAchievementIds.append(id)
            save()
        }
    }

    func isAchievementUnlocked(id: String) -> Bool {
        progress.unlockedAchievementIds.contains(id)
    }

    var currentLevel: AchievementLevel {
        AchievementLevel.allCases.last { progress.achievementPoints >= $0.requiredPoints } ?? .beginner
    }

    private func save() {
        guard let data = try? JSONEncoder().encode(progress) else { return }
        UserDefaults.standard.set(data, forKey: key)
    }
}
