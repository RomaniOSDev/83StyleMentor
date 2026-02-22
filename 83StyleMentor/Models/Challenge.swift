//
//  Challenge.swift
//  83StyleMentor
//

import Foundation

struct MentorChallenge: Identifiable, Codable {
    let id: UUID
    let mentorID: UUID
    let title: String
    let description: String
    let durationDays: Int
    let tasks: [String]
    var isCompleted: Bool
}
