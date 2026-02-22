//
//  Mentor.swift
//  83StyleMentor
//

import Foundation

struct Mentor: Identifiable, Codable, Hashable {
    let id: UUID
    let name: String
    let imageName: String
    let specialization: String
    let bio: String
    let colorHex: String
    var progress: Double
    var isUnlocked: Bool
    var completedLessons: Int
    var totalLessons: Int
    let tagline: String

    var progressPercentage: Int {
        totalLessons > 0 ? Int((Double(completedLessons) / Double(totalLessons)) * 100) : 0
    }

    var isCompleted: Bool {
        totalLessons > 0 && completedLessons >= totalLessons
    }
}
