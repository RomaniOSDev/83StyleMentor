//
//  UserProgress.swift
//  83StyleMentor
//

import Foundation

struct UserProgress: Codable {
    var currentMentorID: UUID?
    var completedLessons: [UUID: Bool]
    var quizScores: [UUID: Int]
    var achievementPoints: Int
    var styleArchetype: String?
    var lastOpenedAt: Date?

    /// Favorite lesson IDs (stored as uuidString for Codable)
    var favoriteLessonIds: [String]
    /// Lesson ID (uuidString) -> note text
    var lessonNotes: [String: String]
    /// Completed challenge IDs (uuidString)
    var completedChallengeIds: [String]
    /// Unlocked achievement IDs (uuidString)
    var unlockedAchievementIds: [String]

    struct PracticeSubmission: Codable {
        let date: Date
        let content: String
        let feedback: String?
    }
    var practiceSubmissions: [UUID: PracticeSubmission]

    init() {
        currentMentorID = nil
        completedLessons = [:]
        quizScores = [:]
        achievementPoints = 0
        styleArchetype = nil
        lastOpenedAt = nil
        practiceSubmissions = [:]
        favoriteLessonIds = []
        lessonNotes = [:]
        completedChallengeIds = []
        unlockedAchievementIds = []
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        currentMentorID = try c.decodeIfPresent(UUID.self, forKey: .currentMentorID)
        completedLessons = try c.decodeIfPresent([UUID: Bool].self, forKey: .completedLessons) ?? [:]
        quizScores = try c.decodeIfPresent([UUID: Int].self, forKey: .quizScores) ?? [:]
        achievementPoints = try c.decodeIfPresent(Int.self, forKey: .achievementPoints) ?? 0
        styleArchetype = try c.decodeIfPresent(String.self, forKey: .styleArchetype)
        lastOpenedAt = try c.decodeIfPresent(Date.self, forKey: .lastOpenedAt)
        practiceSubmissions = try c.decodeIfPresent([UUID: PracticeSubmission].self, forKey: .practiceSubmissions) ?? [:]
        favoriteLessonIds = try c.decodeIfPresent([String].self, forKey: .favoriteLessonIds) ?? []
        lessonNotes = try c.decodeIfPresent([String: String].self, forKey: .lessonNotes) ?? [:]
        completedChallengeIds = try c.decodeIfPresent([String].self, forKey: .completedChallengeIds) ?? []
        unlockedAchievementIds = try c.decodeIfPresent([String].self, forKey: .unlockedAchievementIds) ?? []
    }

    private enum CodingKeys: String, CodingKey {
        case currentMentorID, completedLessons, quizScores, achievementPoints, styleArchetype, lastOpenedAt
        case practiceSubmissions, favoriteLessonIds, lessonNotes, completedChallengeIds, unlockedAchievementIds
    }
}
