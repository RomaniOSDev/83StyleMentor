//
//  ToolsListView.swift
//  83StyleMentor
//

import SwiftUI

struct ToolsListView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                GradientBackground()
                ScrollView {
                    VStack(spacing: 16) {
                        toolRow(icon: "circle.hexagongrid.fill", title: "Color Wheel", subtitle: "Harmonious color combinations") {
                            ColorWheelToolView()
                        }
                        toolRow(icon: "person.fill", title: "Silhouette Builder", subtitle: "Flattering cuts for your body type") {
                            SilhouetteToolView()
                        }
                        toolRow(icon: "dollarsign.circle.fill", title: "Budget Planner", subtitle: "Plan spending by category") {
                            BudgetPlannerToolView()
                        }
                        toolRow(icon: "leaf.fill", title: "Eco Calculator", subtitle: "Your wardrobe's footprint") {
                            EcoCalculatorToolView()
                        }
                    }
                    .padding(20)
                }
            }
            .navigationTitle("Tools")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private func toolRow<Destination: View>(icon: String, title: String, subtitle: String, destination: @escaping () -> Destination) -> some View {
        NavigationLink(destination: destination()) {
            HStack(spacing: 16) {
                Image(systemName: icon)
                    .font(.system(size: 28))
                    .foregroundColor(AppColors.accent)
                    .frame(width: 44, height: 44)
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.headline)
                        .foregroundColor(.black)
                    Text(subtitle)
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                Spacer()
                Image(systemName: "chevron.right")
                    .foregroundColor(AppColors.accent)
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(AppGradients.card)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(AppColors.accent.opacity(0.15), lineWidth: 1)
                    )
                    .shadow(color: AppGradients.shadowTint, radius: 10)
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    ToolsListView()
}
