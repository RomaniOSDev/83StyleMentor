//
//  ColorWheelToolView.swift
//  83StyleMentor
//

import SwiftUI

struct ColorWheelToolView: View {
    private let segments: [(name: String, color: Color)] = [
        ("Red", Color(hex: "E53935")),
        ("Orange", Color(hex: "FB8C00")),
        ("Yellow", Color(hex: "FDD835")),
        ("Green", Color(hex: "43A047")),
        ("Teal", Color(hex: "00897B")),
        ("Blue", Color(hex: "1E88E5")),
        ("Violet", Color(hex: "8E24AA")),
        ("Pink", Color(hex: "D81B60"))
    ]

    var body: some View {
        ZStack {
            GradientBackground()
            ScrollView {
                VStack(spacing: 24) {
                    ZStack {
                        ForEach(Array(segments.enumerated()), id: \.offset) { index, seg in
                            Circle()
                                .fill(seg.color)
                                .frame(width: 80, height: 80)
                                .offset(y: -70)
                                .rotationEffect(.degrees(Double(index) * 45))
                        }
                        Circle()
                            .fill(Color.white)
                            .frame(width: 100, height: 100)
                            .overlay(Circle().stroke(AppColors.accentDeep, lineWidth: 2))
                    }
                    .frame(height: 220)

                    VStack(alignment: .leading, spacing: 12) {
                        Text("Combinations")
                            .font(.headline)
                            .foregroundColor(AppColors.accentDeep)
                        Text("Complementary: opposite on the wheel (e.g. red–green). Analogous: next to each other (e.g. blue–teal). Triadic: three evenly spaced.")
                            .font(.subheadline)
                            .foregroundColor(.black)
                    }
                    .padding(.horizontal, 20)

                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 8) {
                        ForEach(segments, id: \.name) { seg in
                            HStack(spacing: 8) {
                                Circle()
                                    .fill(seg.color)
                                    .frame(width: 24, height: 24)
                                Text(seg.name)
                                    .font(.caption)
                                    .foregroundColor(.black)
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                        }
                    }
                    .padding(.horizontal, 20)
                }
                .padding(.vertical, 24)
            }
        }
        .navigationTitle("Color Wheel")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack { ColorWheelToolView() }
}
