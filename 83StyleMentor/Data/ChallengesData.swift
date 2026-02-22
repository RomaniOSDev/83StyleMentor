//
//  ChallengesData.swift
//  83StyleMentor
//

import Foundation

enum ChallengesData {
    static let sophiaID = UUID(uuidString: "11111111-1111-1111-1111-111111111101")!
    static let aliceID = UUID(uuidString: "11111111-1111-1111-1111-111111111102")!
    static let annaID = UUID(uuidString: "11111111-1111-1111-1111-111111111105")!
    static let elenaID = UUID(uuidString: "11111111-1111-1111-1111-111111111106")!

    static var allChallenges: [MentorChallenge] {
        [
            MentorChallenge(
                id: UUID(uuidString: "c001c001-c001-c001-c001-c001c001c001")!,
                mentorID: sophiaID,
                title: "Week of Color Combinations",
                description: "Wear a different color combination each day. Note what works and what doesn't.",
                durationDays: 7,
                tasks: [
                    "Day 1: Complementary colors",
                    "Day 2: Analogous colors",
                    "Day 3: Triadic scheme",
                    "Day 4: Neutral + one accent",
                    "Day 5: Monochrome",
                    "Day 6: Your best color",
                    "Day 7: Mix from the week"
                ],
                isCompleted: false
            ),
            MentorChallenge(
                id: UUID(uuidString: "c002c002-c002-c002-c002-c002c002c002")!,
                mentorID: aliceID,
                title: "Silhouette Week",
                description: "Focus on your silhouette. Choose one flattering cut per day.",
                durationDays: 7,
                tasks: [
                    "Day 1: Define your waist",
                    "Day 2: Balance proportions",
                    "Day 3: Vertical lines",
                    "Day 4: A-line or fit-and-flare",
                    "Day 5: Structured shoulders",
                    "Day 6: Your body type best",
                    "Day 7: Full outfit review"
                ],
                isCompleted: false
            ),
            MentorChallenge(
                id: UUID(uuidString: "c003c003-c003-c003-c003-c003c003c003")!,
                mentorID: annaID,
                title: "Week of Accessories",
                description: "One accessory focus per day. Bags, jewelry, scarves, hats.",
                durationDays: 7,
                tasks: [
                    "Day 1: Statement bag",
                    "Day 2: Earrings only",
                    "Day 3: Scarf or neckerchief",
                    "Day 4: Belt as accent",
                    "Day 5: Watch + one piece",
                    "Day 6: Hat or headband",
                    "Day 7: Full accessory set"
                ],
                isCompleted: false
            ),
            MentorChallenge(
                id: UUID(uuidString: "c004c004-c004-c004-c004-c004c004c004")!,
                mentorID: elenaID,
                title: "Upcycling Week",
                description: "Repair, alter, or repurpose at least one item this week.",
                durationDays: 7,
                tasks: [
                    "Day 1: Mend one item (button, hem)",
                    "Day 2: List 3 items to repurpose",
                    "Day 3: Swap with a friend",
                    "Day 4: Dye or refresh one piece",
                    "Day 5: Turn something into something else",
                    "Day 6: Donate what you don't wear",
                    "Day 7: Capsule check"
                ],
                isCompleted: false
            )
        ]
    }
}
