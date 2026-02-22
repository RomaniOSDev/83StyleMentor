//
//  AddWardrobeItemView.swift
//  83StyleMentor
//

import SwiftUI

struct AddWardrobeItemView: View {
    @ObservedObject var wardrobeStore: WardrobeStore
    @Environment(\.dismiss) private var dismiss

    @State private var name = ""
    @State private var category: WardrobeItem.Category = .top
    @State private var color = ""
    @State private var season: WardrobeItem.Season = .all
    @State private var notes = ""

    var body: some View {
        NavigationStack {
            ZStack {
                GradientBackground()
                Form {
                    TextField("Name (e.g. Navy blazer)", text: $name)
                    Picker("Category", selection: $category) {
                        ForEach(WardrobeItem.Category.allCases, id: \.self) { cat in
                            Text(cat.rawValue).tag(cat)
                        }
                    }
                    TextField("Color", text: $color)
                        .autocapitalization(.none)
                    Picker("Season", selection: $season) {
                        ForEach(WardrobeItem.Season.allCases, id: \.self) { s in
                            Text(s.rawValue).tag(s)
                        }
                    }
                    TextField("Notes (optional)", text: $notes, axis: .vertical)
                        .lineLimit(3...6)
                }
            }
            .navigationTitle("Add item")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                        .foregroundColor(AppColors.accent)
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let item = WardrobeItem(
                            name: name.isEmpty ? "New item" : name,
                            category: category,
                            color: color.isEmpty ? "Other" : color,
                            season: season,
                            notes: notes
                        )
                        wardrobeStore.add(item)
                        dismiss()
                    }
                    .fontWeight(.semibold)
                    .foregroundColor(name.isEmpty ? .gray : AppColors.accent)
                    .disabled(name.isEmpty)
                }
            }
        }
    }
}

#Preview {
    AddWardrobeItemView(wardrobeStore: WardrobeStore())
}
