//
//  Achievement.swift
//  83StyleMentor
//

import Foundation

struct Achievement: Identifiable {
    let id: String
    let title: String
    let description: String
    let iconName: String
    let points: Int
}

enum AchievementLevel: Int, CaseIterable {
    case beginner = 0      // 0
    case colorExpert = 1   // 1 mentor
    case silhouetteMaster = 2
    case fashionHistorian = 3
    case fabricExpert = 4
    case accessoryGuru = 5
    case ecoStylist = 6
    case budgetStrategist = 7
    case stylePsychologist = 8
    case styleMentor = 9   // all 8

    var title: String {
        switch self {
        case .beginner: return "Style Beginner"
        case .colorExpert: return "Color Expert"
        case .silhouetteMaster: return "Silhouette Master"
        case .fashionHistorian: return "Fashion Historian"
        case .fabricExpert: return "Fabric Expert"
        case .accessoryGuru: return "Accessory Guru"
        case .ecoStylist: return "Eco-Stylist"
        case .budgetStrategist: return "Budget Strategist"
        case .stylePsychologist: return "Psychology of Style"
        case .styleMentor: return "Style Mentor"
        }
    }

    var requiredPoints: Int {
        switch self {
        case .beginner: return 0
        case .colorExpert: return 30
        case .silhouetteMaster: return 60
        case .fashionHistorian: return 90
        case .fabricExpert: return 120
        case .accessoryGuru: return 150
        case .ecoStylist: return 180
        case .budgetStrategist: return 210
        case .stylePsychologist: return 240
        case .styleMentor: return 300
        }
    }
}
