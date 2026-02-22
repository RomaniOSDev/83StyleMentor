//
//  AchievementsData.swift
//  83StyleMentor
//

import Foundation

enum AchievementsData {
    static var allAchievements: [Achievement] {
        [
            Achievement(id: "first_lesson", title: "First Step", description: "Complete your first lesson", iconName: "star.fill", points: 10),
            Achievement(id: "sophia_done", title: "Color Expert", description: "Complete all Sophia's lessons", iconName: "paintpalette.fill", points: 30),
            Achievement(id: "alice_done", title: "Silhouette Master", description: "Complete all Alice's lessons", iconName: "person.fill", points: 30),
            Achievement(id: "victoria_done", title: "Fashion Historian", description: "Complete all Victoria's lessons", iconName: "clock.fill", points: 30),
            Achievement(id: "marina_done", title: "Fabric Expert", description: "Complete all Marina's lessons", iconName: "square.stack.3d.up.fill", points: 30),
            Achievement(id: "anna_done", title: "Accessory Guru", description: "Complete all Anna's lessons", iconName: "bag.fill", points: 30),
            Achievement(id: "elena_done", title: "Eco-Stylist", description: "Complete all Elena's lessons", iconName: "leaf.fill", points: 30),
            Achievement(id: "christina_done", title: "Budget Strategist", description: "Complete all Christina's lessons", iconName: "dollarsign.circle.fill", points: 30),
            Achievement(id: "irina_done", title: "Psychology of Style", description: "Complete all Irina's lessons", iconName: "brain.head.profile", points: 30),
            Achievement(id: "all_mentors", title: "Style Mentor", description: "Complete all 8 mentors", iconName: "graduationcap.fill", points: 50),
            Achievement(id: "first_challenge", title: "Challenger", description: "Complete one weekly challenge", iconName: "flame.fill", points: 15),
            Achievement(id: "quiz_perfect", title: "Perfect Score", description: "Get all quiz answers right in a lesson", iconName: "checkmark.circle.fill", points: 5)
        ]
    }
}
