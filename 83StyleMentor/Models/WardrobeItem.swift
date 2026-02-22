//
//  WardrobeItem.swift
//  83StyleMentor
//

import Foundation

struct WardrobeItem: Identifiable, Codable, Hashable {
    let id: UUID
    var name: String
    var category: Category
    var color: String
    var season: Season
    var notes: String

    enum Category: String, Codable, CaseIterable {
        case top = "Top"
        case bottom = "Bottom"
        case dress = "Dress"
        case outerwear = "Outerwear"
        case shoes = "Shoes"
        case bag = "Bag"
        case accessory = "Accessory"
        case other = "Other"
    }

    enum Season: String, Codable, CaseIterable {
        case all = "All season"
        case spring = "Spring"
        case summer = "Summer"
        case autumn = "Autumn"
        case winter = "Winter"
    }

    init(id: UUID = UUID(), name: String, category: Category, color: String, season: Season, notes: String = "") {
        self.id = id
        self.name = name
        self.category = category
        self.color = color
        self.season = season
        self.notes = notes
    }
}
