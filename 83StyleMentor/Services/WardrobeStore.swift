//
//  WardrobeStore.swift
//  83StyleMentor
//

import Foundation
import Combine
import SwiftUI

final class WardrobeStore: ObservableObject {
    @Published var items: [WardrobeItem]

    private let key = "stylementor_wardrobe"

    init() {
        if let data = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode([WardrobeItem].self, from: data) {
            items = decoded
        } else {
            items = []
        }
    }

    func add(_ item: WardrobeItem) {
        items.append(item)
        save()
    }

    func update(_ item: WardrobeItem) {
        if let i = items.firstIndex(where: { $0.id == item.id }) {
            items[i] = item
            save()
        }
    }

    func delete(_ item: WardrobeItem) {
        items.removeAll { $0.id == item.id }
        save()
    }

    func items(by category: WardrobeItem.Category) -> [WardrobeItem] {
        items.filter { $0.category == category }
    }

    private func save() {
        guard let data = try? JSONEncoder().encode(items) else { return }
        UserDefaults.standard.set(data, forKey: key)
    }
}
