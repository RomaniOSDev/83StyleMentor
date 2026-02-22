//
//  BudgetPlannerToolView.swift
//  83StyleMentor
//

import SwiftUI

struct BudgetPlannerToolView: View {
    @AppStorage("stylementor_budget_total") private var totalBudget: Double = 500
    @State private var tops: Double = 100
    @State private var bottoms: Double = 80
    @State private var shoes: Double = 120
    @State private var outerwear: Double = 150
    @State private var accessories: Double = 50

    private var sum: Double { tops + bottoms + shoes + outerwear + accessories }
    private var isOver: Bool { sum > totalBudget }

    var body: some View {
        ZStack {
            GradientBackground()
            ScrollView {
                VStack(spacing: 24) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Season budget")
                            .font(.headline)
                            .foregroundColor(AppColors.accentDeep)
                        HStack {
                            Text("$")
                                .foregroundColor(.gray)
                            TextField("Amount", value: $totalBudget, format: .number)
                                .keyboardType(.decimalPad)
                                .padding(12)
                                .background(Color.white)
                                .cornerRadius(10)
                        }
                    }
                    .padding(.horizontal, 20)

                    VStack(alignment: .leading, spacing: 12) {
                        Text("By category")
                            .font(.headline)
                            .foregroundColor(AppColors.accentDeep)
                        budgetRow("Tops", binding: $tops)
                        budgetRow("Bottoms", binding: $bottoms)
                        budgetRow("Shoes", binding: $shoes)
                        budgetRow("Outerwear", binding: $outerwear)
                        budgetRow("Accessories", binding: $accessories)
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color.white)
                            .shadow(color: .black.opacity(0.06), radius: 10)
                    )
                    .padding(.horizontal, 20)

                    HStack {
                        Text("Total: $\(Int(sum))")
                            .font(.headline)
                            .foregroundColor(isOver ? .red : AppColors.accentDeep)
                        if isOver {
                            Text("Over budget")
                                .font(.caption)
                                .foregroundColor(.red)
                        }
                    }
                }
                .padding(.vertical, 24)
            }
        }
        .navigationTitle("Budget Planner")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func budgetRow(_ label: String, binding: Binding<Double>) -> some View {
        HStack {
            Text(label)
                .foregroundColor(.black)
            Spacer()
            TextField("0", value: binding, format: .number)
                .keyboardType(.decimalPad)
                .multilineTextAlignment(.trailing)
                .frame(width: 80)
                .padding(8)
                .background(Color.gray.opacity(0.1))
                .cornerRadius(8)
        }
    }
}

#Preview {
    NavigationStack { BudgetPlannerToolView() }
}
