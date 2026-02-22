//
//  EditWardrobeItemView.swift
//  83StyleMentor
//

import SwiftUI

struct EditWardrobeItemView: View {
    let item: WardrobeItem
    @ObservedObject var wardrobeStore: WardrobeStore
    @Environment(\.dismiss) private var dismiss

    @State private var name: String = ""
    @State private var category: WardrobeItem.Category = .top
    @State private var color: String = ""
    @State private var season: WardrobeItem.Season = .all
    @State private var notes: String = ""
    @State private var showDelete = false
    @State private var didDelete = false

    var body: some View {
        ZStack {
            GradientBackground()
            Form {
                TextField("Name", text: $name)
                Picker("Category", selection: $category) {
                    ForEach(WardrobeItem.Category.allCases, id: \.self) { cat in
                        Text(cat.rawValue).tag(cat)
                    }
                }
                TextField("Color", text: $color)
                Picker("Season", selection: $season) {
                    ForEach(WardrobeItem.Season.allCases, id: \.self) { s in
                        Text(s.rawValue).tag(s)
                    }
                }
                TextField("Notes", text: $notes, axis: .vertical)
                    .lineLimit(3...6)
                Section {
                    Button("Delete item", role: .destructive) {
                        showDelete = true
                    }
                }
            }
        }
        .navigationTitle("Edit item")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            name = item.name
            category = item.category
            color = item.color
            season = item.season
            notes = item.notes
        }
        .onDisappear {
            guard !didDelete else { return }
            let updated = WardrobeItem(
                id: item.id,
                name: name,
                category: category,
                color: color,
                season: season,
                notes: notes
            )
            wardrobeStore.update(updated)
        }
        .alert("Delete item?", isPresented: $showDelete) {
            Button("Cancel", role: .cancel) {}
            Button("Delete", role: .destructive) {
                didDelete = true
                wardrobeStore.delete(item)
                dismiss()
            }
        } message: {
            Text("This cannot be undone.")
        }
    }
}
