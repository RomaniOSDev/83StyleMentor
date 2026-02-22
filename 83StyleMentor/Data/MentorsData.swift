//
//  MentorsData.swift
//  83StyleMentor
//

import Foundation

enum MentorsData {

    static func allMentors(progress: UserProgress) -> [Mentor] {
        let base = baseMentors
        let lessons = LessonsData.allLessons
        return base.map { mentor in
            let mentorLessons = lessons.filter { $0.mentorID == mentor.id }
            let completed = mentorLessons.filter { progress.completedLessons[$0.id] == true }.count
            return Mentor(
                id: mentor.id,
                name: mentor.name,
                imageName: mentor.imageName,
                specialization: mentor.specialization,
                bio: mentor.bio,
                colorHex: mentor.colorHex,
                progress: mentorLessons.isEmpty ? 0 : Double(completed) / Double(mentorLessons.count),
                isUnlocked: mentor.isUnlocked,
                completedLessons: completed,
                totalLessons: mentorLessons.count,
                tagline: mentor.tagline
            )
        }
    }

    private static let baseMentors: [Mentor] = [
        Mentor(
            id: UUID(uuidString: "11111111-1111-1111-1111-111111111101")!,
            name: "Sophia",
            imageName: "girl1",
            specialization: "Color Alchemy",
            bio: "Former artist, now color consultant. I help you discover your color type and build harmonious palettes.",
            colorHex: "02AFEF",
            progress: 0,
            isUnlocked: true,
            completedLessons: 0,
            totalLessons: 3,
            tagline: "Color types, color wheel, psychology of color. Feature: Interactive color wheel with your photo."
        ),
        Mentor(
            id: UUID(uuidString: "11111111-1111-1111-1111-111111111102")!,
            name: "Alice",
            imageName: "girl2",
            specialization: "Silhouette Architect",
            bio: "Architect turned stylist. I teach how to dress for your body type and create the perfect silhouette.",
            colorHex: "018CD0",
            progress: 0,
            isUnlocked: true,
            completedLessons: 0,
            totalLessons: 3,
            tagline: "Body types, flattering cuts, optical illusions in clothing. Feature: Silhouette builder."
        ),
        Mentor(
            id: UUID(uuidString: "11111111-1111-1111-1111-111111111103")!,
            name: "Victoria",
            imageName: "girl3",
            specialization: "Fashion Historian",
            bio: "Museum curator, PhD in costume history. Discover decades of fashion and how to wear vintage today.",
            colorHex: "018CD0",
            progress: 0,
            isUnlocked: true,
            completedLessons: 0,
            totalLessons: 3,
            tagline: "20th century fashion by decade, vintage in modern life. Feature: Interactive fashion timeline."
        ),
        Mentor(
            id: UUID(uuidString: "11111111-1111-1111-1111-111111111104")!,
            name: "Marina",
            imageName: "girl4",
            specialization: "Fabric Expert",
            bio: "Daughter of a seamstress, chemist by training. Natural vs synthetic, quality and care.",
            colorHex: "02AFEF",
            progress: 0,
            isUnlocked: true,
            completedLessons: 0,
            totalLessons: 3,
            tagline: "Fabrics, materials, quality, care. Feature: Fabric library with samples."
        ),
        Mentor(
            id: UUID(uuidString: "11111111-1111-1111-1111-111111111105")!,
            name: "Anna",
            imageName: "girl5",
            specialization: "Accessory Diplomat",
            bio: "Jeweler and vintage accessory collector. Bags, jewelry, scarves, and shoes to complete any look.",
            colorHex: "018CD0",
            progress: 0,
            isUnlocked: true,
            completedLessons: 0,
            totalLessons: 3,
            tagline: "Choosing bags, jewelry etiquette, scarves and hats. Feature: Virtual accessory try-on."
        ),
        Mentor(
            id: UUID(uuidString: "11111111-1111-1111-1111-111111111106")!,
            name: "Elena",
            imageName: "girl6",
            specialization: "Eco-Stylist",
            bio: "Eco activist, founder of a sustainable brand. Capsule wardrobe, upcycling, and reading labels.",
            colorHex: "02AFEF",
            progress: 0,
            isUnlocked: true,
            completedLessons: 0,
            totalLessons: 3,
            tagline: "Sustainable fashion, capsule wardrobe, upcycling. Feature: Your wardrobe's eco footprint calculator."
        ),
        Mentor(
            id: UUID(uuidString: "11111111-1111-1111-1111-111111111107")!,
            name: "Christina",
            imageName: "girl7",
            specialization: "Budget Strategist",
            bio: "Ex financial analyst turned stylist. Smart shopping lists, sales, and investment pieces.",
            colorHex: "018CD0",
            progress: 0,
            isUnlocked: true,
            completedLessons: 0,
            totalLessons: 3,
            tagline: "Shopping lists, when to buy on sale, price vs quality. Feature: Clothing budget planner."
        ),
        Mentor(
            id: UUID(uuidString: "11111111-1111-1111-1111-111111111108")!,
            name: "Irina",
            imageName: "girl8",
            specialization: "Psychology of Style",
            bio: "Psychologist and image consultant. How clothes affect mood, confidence, and personal brand.",
            colorHex: "02AFEF",
            progress: 0,
            isUnlocked: true,
            completedLessons: 0,
            totalLessons: 3,
            tagline: "Self-expression, dress codes, style for life situations. Feature: Your style archetype test."
        )
    ]
}
