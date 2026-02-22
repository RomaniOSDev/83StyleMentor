//
//  SilhouetteToolView.swift
//  83StyleMentor
//

import SwiftUI

struct SilhouetteToolView: View {
    @State private var selectedType: BodyType = .hourglass

    enum BodyType: String, CaseIterable {
        case hourglass = "Hourglass"
        case pear = "Pear"
        case apple = "Apple"
        case rectangle = "Rectangle"
        case invertedTriangle = "Inverted triangle"
    }

    private var tips: [String] {
        switch selectedType {
        case .hourglass: return ["Define waist with belts", "Fitted silhouettes", "V-necks and wrap tops"]
        case .pear: return ["Draw attention upward", "A-line skirts", "Structured shoulders"]
        case .apple: return ["V-necks lengthen", "Empire waist", "Straight or slight A-line"]
        case .rectangle: return ["Create curves with layers", "Belts at waist", "Ruffles and volume"]
        case .invertedTriangle: return ["Balance with volume on bottom", "Wide-leg trousers", "Softer shoulders"]
        }
    }

    var body: some View {
        ZStack {
            GradientBackground()
            ScrollView {
                VStack(spacing: 24) {
                    Text("Select your body type")
                        .font(.headline)
                        .foregroundColor(AppColors.accentDeep)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 20)

                    Picker("Body type", selection: $selectedType) {
                        ForEach(BodyType.allCases, id: \.self) { type in
                            Text(type.rawValue).tag(type)
                        }
                    }
                    .pickerStyle(.menu)
                    .padding(.horizontal, 20)

                    VStack(alignment: .leading, spacing: 12) {
                        Text("What works for you")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .foregroundColor(.black)
                        ForEach(tips, id: \.self) { tip in
                            HStack(alignment: .top, spacing: 8) {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundColor(AppColors.accent)
                                Text(tip)
                                    .font(.subheadline)
                                    .foregroundColor(.black)
                            }
                        }
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(AppGradients.card)
                            .shadow(color: AppGradients.shadowTint, radius: 6)
                    )
                    .padding(.horizontal, 20)
                }
                .padding(.vertical, 24)
            }
        }
        .navigationTitle("Silhouette Builder")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack { SilhouetteToolView() }
}
