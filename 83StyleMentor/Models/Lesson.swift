//
//  Lesson.swift
//  83StyleMentor
//

import Foundation

struct Lesson: Identifiable, Codable, Hashable {
    let id: UUID
    let mentorID: UUID
    let title: String
    let type: LessonType
    let estimatedTime: Int
    let difficulty: Difficulty
    let content: String
    let videoURL: URL?
    let imageNames: [String]
    let quizQuestions: [QuizQuestion]?
    let practiceAssignment: PracticeAssignment?
    let hasInteractiveElement: Bool

    enum LessonType: String, Codable, CaseIterable {
        case video
        case reading
        case interactive
        case practice
        case quiz
    }

    enum Difficulty: String, Codable, CaseIterable {
        case beginner
        case intermediate
        case advanced
    }
}

struct QuizQuestion: Identifiable, Codable, Hashable {
    let id: UUID
    let question: String
    let options: [String]
    let correctIndex: Int
}

struct PracticeAssignment: Identifiable, Codable, Hashable {
    let id: UUID
    let title: String
    let description: String
    let tip: String?
}
