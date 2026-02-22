//
//  WardrobeListView.swift
//  83StyleMentor
//

import SwiftUI

struct WardrobeListView: View {
    @EnvironmentObject var wardrobeStore: WardrobeStore
    @State private var showAdd = false
    @State private var selectedCategory: WardrobeItem.Category?

    var body: some View {
        NavigationStack {
            ZStack {
                GradientBackground()
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        categoryFilter
                        if filteredItems.isEmpty {
                            emptyState
                        } else {
                            itemList
                        }
                    }
                    .padding(.vertical, 20)
                }
            }
            .navigationTitle("My Wardrobe")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        showAdd = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .foregroundColor(AppColors.accent)
                    }
                }
            }
            .sheet(isPresented: $showAdd) {
                AddWardrobeItemView(wardrobeStore: wardrobeStore)
            }
            .navigationDestination(for: WardrobeItem.self) { item in
                EditWardrobeItemView(item: item, wardrobeStore: wardrobeStore)
            }
            .navigationDestination(for: String.self) { _ in
                OutfitBuilderView()
                    .environmentObject(wardrobeStore)
            }
        }
    }

    private var filteredItems: [WardrobeItem] {
        guard let cat = selectedCategory else { return wardrobeStore.items }
        return wardrobeStore.items.filter { $0.category == cat }
    }

    private var categoryFilter: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                FilterChip(title: "All", selected: selectedCategory == nil) {
                    selectedCategory = nil
                }
                ForEach(WardrobeItem.Category.allCases, id: \.self) { cat in
                    FilterChip(title: cat.rawValue, selected: selectedCategory == cat) {
                        selectedCategory = cat
                    }
                }
            }
            .padding(.horizontal, 20)
        }
        .padding(.bottom, 8)
    }

    private var emptyState: some View {
        VStack(spacing: 16) {
            Image(systemName: "tshirt")
                .font(.system(size: 48))
                .foregroundColor(AppColors.accent.opacity(0.6))
            Text("No items yet")
                .font(.headline)
                .foregroundColor(.black)
            Text("Add your first piece to build your virtual wardrobe.")
                .font(.subheadline)
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
            Button("Add item", action: { showAdd = true })
                .foregroundColor(.white)
                .padding(.horizontal, 24)
                .padding(.vertical, 12)
                .background(AppColors.accent)
                .clipShape(Capsule())
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 40)
    }

    private var itemList: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("\(filteredItems.count) items")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .padding(.horizontal, 20)
                Spacer()
                NavigationLink(value: "outfit") {
                    Text("Build outfit")
                        .font(.caption)
                        .foregroundColor(AppColors.accent)
                }
                .padding(.horizontal, 20)
            }
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 100))], spacing: 12) {
                ForEach(filteredItems) { item in
                    NavigationLink(value: item) {
                        WardrobeItemCard(item: item)
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
            .padding(.horizontal, 20)
        }
    }
}

struct FilterChip: View {
    let title: String
    let selected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.caption)
                .fontWeight(selected ? .semibold : .regular)
                .foregroundColor(selected ? .white : .black)
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(
                    selected
                        ? LinearGradient(colors: [AppColors.accent, AppColors.accentDeep], startPoint: .leading, endPoint: .trailing)
                        : LinearGradient(colors: [Color.gray.opacity(0.15), Color.gray.opacity(0.15)], startPoint: .leading, endPoint: .trailing)
                )
                .clipShape(Capsule())
        }
        .buttonStyle(PlainButtonStyle())
    }
}

struct WardrobeItemCard: View {
    let item: WardrobeItem

    var body: some View {
        VStack(spacing: 8) {
            RoundedRectangle(cornerRadius: 8)
                .fill(Color(hex: colorHex(for: item.color)))
                .frame(height: 60)
            Text(item.name)
                .font(.caption)
                .foregroundColor(.black)
                .lineLimit(2)
                .multilineTextAlignment(.center)
        }
        .padding(8)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(AppGradients.card)
                .shadow(color: AppGradients.shadowTint, radius: 6)
        )
    }

    private func colorHex(for name: String) -> String {
        let lower = name.lowercased()
        if lower.contains("black") { return "333333" }
        if lower.contains("white") { return "F5F5F5" }
        if lower.contains("navy") || lower.contains("blue") { return "1E88E5" }
        if lower.contains("red") { return "C62828" }
        if lower.contains("green") { return "2E7D32" }
        if lower.contains("gray") || lower.contains("grey") { return "757575" }
        if lower.contains("beige") || lower.contains("tan") { return "D7CCC8" }
        return "BDBDBD"
    }
}

#Preview {
    WardrobeListView()
        .environmentObject(WardrobeStore())
}
