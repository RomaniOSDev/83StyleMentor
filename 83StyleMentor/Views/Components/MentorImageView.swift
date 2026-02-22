//
//  MentorImageView.swift
//  83StyleMentor
//

import SwiftUI

struct MentorImageView: View {
    let imageName: String
    let size: CGFloat

    var body: some View {
        Group {
            if UIImage(named: imageName) != nil {
                Image(imageName)
                    .resizable()
                    .scaledToFill()
            } else {
                Image(systemName: "person.circle.fill")
                    .resizable()
                    .scaledToFit()
                    .foregroundColor(AppColors.accent.opacity(0.6))
            }
        }
        .frame(width: size, height: size)
        .clipShape(Circle())
    }
}

#Preview {
    MentorImageView(imageName: "girl1", size: 120)
}
