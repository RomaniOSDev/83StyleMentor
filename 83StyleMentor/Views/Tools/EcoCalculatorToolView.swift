//
//  EcoCalculatorToolView.swift
//  83StyleMentor
//

import SwiftUI

struct EcoCalculatorToolView: View {
    @State private var topsCount: Int = 10
    @State private var bottomsCount: Int = 6
    @State private var shoesCount: Int = 4
    @State private var newItemsPerMonth: Int = 2

    /// Rough kg CO2 equivalent per item category (simplified)
    private var estimatedFootprint: Int {
        let tops = topsCount * 8
        let bottoms = bottomsCount * 12
        let shoes = shoesCount * 14
        let newRate = newItemsPerMonth * 10
        return tops + bottoms + shoes + (newRate * 6)
    }

    var body: some View {
        ZStack {
            GradientBackground()
            ScrollView {
                VStack(spacing: 24) {
                    Text("Estimate your wardrobe's impact. Numbers are approximate.")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .padding(.horizontal, 20)

                    VStack(alignment: .leading, spacing: 16) {
                        Stepper("Tops: \(topsCount)", value: $topsCount, in: 0...100)
                            .foregroundColor(.black)
                        Stepper("Bottoms: \(bottomsCount)", value: $bottomsCount, in: 0...50)
                            .foregroundColor(.black)
                        Stepper("Shoes: \(shoesCount)", value: $shoesCount, in: 0...30)
                            .foregroundColor(.black)
                        Stepper("New items per month: \(newItemsPerMonth)", value: $newItemsPerMonth, in: 0...20)
                            .foregroundColor(.black)
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color.white)
                            .shadow(color: .black.opacity(0.06), radius: 10)
                    )
                    .padding(.horizontal, 20)

                    VStack(spacing: 8) {
                        Text("Estimated footprint")
                            .font(.headline)
                            .foregroundColor(AppColors.accentDeep)
                        Text("~ \(estimatedFootprint) kg CO₂ eq / year")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.black)
                        Text("Reduce by buying less, choosing quality, and repairing.")
                            .font(.caption)
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(AppColors.accent.opacity(0.1))
                    )
                    .padding(.horizontal, 20)
                }
                .padding(.vertical, 24)
            }
        }
        .navigationTitle("Eco Calculator")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack { EcoCalculatorToolView() }
}
