//
//  OutfitBuilderView.swift
//  83StyleMentor
//

import SwiftUI

struct OutfitBuilderView: View {
    @EnvironmentObject var wardrobeStore: WardrobeStore
    @State private var selectedTop: WardrobeItem?
    @State private var selectedBottom: WardrobeItem?
    @State private var selectedShoes: WardrobeItem?
    @State private var selectedOuter: WardrobeItem?
    @State private var selectedAccessory: WardrobeItem?

    var body: some View {
        ZStack {
            GradientBackground()
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Pick one from each category to build an outfit.")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .padding(.horizontal, 20)

                    outfitRow("Top", items: wardrobeStore.items(by: .top), selection: $selectedTop)
                    outfitRow("Bottom", items: wardrobeStore.items(by: .bottom), selection: $selectedBottom)
                    outfitRow("Shoes", items: wardrobeStore.items(by: .shoes), selection: $selectedShoes)
                    outfitRow("Outerwear", items: wardrobeStore.items(by: .outerwear), selection: $selectedOuter)
                    outfitRow("Accessory", items: wardrobeStore.items(by: .accessory), selection: $selectedAccessory)

                    if selectedTop != nil || selectedBottom != nil || selectedShoes != nil {
                        summarySection
                    }
                }
                .padding(.vertical, 24)
            }
        }
        .navigationTitle("Build outfit")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func outfitRow(_ title: String, items: [WardrobeItem], selection: Binding<WardrobeItem?>) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline)
                .foregroundColor(AppColors.accentDeep)
                .padding(.horizontal, 20)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(items) { item in
                        Button {
                            selection.wrappedValue = item
                        } label: {
                            VStack(spacing: 6) {
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(Color.gray.opacity(0.3))
                                    .frame(width: 70, height: 70)
                                Text(item.name)
                                    .font(.caption2)
                                    .foregroundColor(.black)
                                    .lineLimit(1)
                            }
                            .padding(8)
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(selection.wrappedValue?.id == item.id ? AppColors.accent.opacity(0.2) : Color.white)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(selection.wrappedValue?.id == item.id ? AppColors.accent : Color.clear, lineWidth: 2)
                                    )
                            )
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding(.horizontal, 20)
            }
        }
    }

    private var summarySection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Your outfit")
                .font(.headline)
                .foregroundColor(AppColors.accentDeep)
                .padding(.horizontal, 20)
            VStack(alignment: .leading, spacing: 6) {
                if let t = selectedTop { row("Top", t) }
                if let b = selectedBottom { row("Bottom", b) }
                if let s = selectedShoes { row("Shoes", s) }
                if let o = selectedOuter { row("Outerwear", o) }
                if let a = selectedAccessory { row("Accessory", a) }
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(AppGradients.card)
                    .shadow(color: AppGradients.shadowTint, radius: 8)
            )
            .padding(.horizontal, 20)
        }
    }

    private func row(_ label: String, _ item: WardrobeItem) -> some View {
        HStack {
            Text("\(label):")
                .font(.subheadline)
                .foregroundColor(.gray)
            Text(item.name)
                .font(.subheadline)
                .foregroundColor(.black)
        }
    }
}

#Preview {
    NavigationStack {
        OutfitBuilderView()
            .environmentObject(WardrobeStore())
    }
}
