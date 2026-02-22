//
//  HeaderView.swift
//  83StyleMentor
//

import SwiftUI

struct HeaderView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Learn style. Find yours.")
                .font(.caption)
                .foregroundColor(Color(hex: "018CD0"))
            Text("Style Mentor")
                .font(.title)
                .fontWeight(.bold)
                .foregroundColor(.black)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 20)
        .padding(.top, 8)
    }
}

#Preview {
    HeaderView()
        .background(AppColors.background)
}
