//
//  LessonsData.swift
//  83StyleMentor
//

import Foundation

enum LessonsData {
    static let sophiaID = UUID(uuidString: "11111111-1111-1111-1111-111111111101")!
    static let aliceID = UUID(uuidString: "11111111-1111-1111-1111-111111111102")!
    static let victoriaID = UUID(uuidString: "11111111-1111-1111-1111-111111111103")!
    static let marinaID = UUID(uuidString: "11111111-1111-1111-1111-111111111104")!
    static let annaID = UUID(uuidString: "11111111-1111-1111-1111-111111111105")!
    static let elenaID = UUID(uuidString: "11111111-1111-1111-1111-111111111106")!
    static let christinaID = UUID(uuidString: "11111111-1111-1111-1111-111111111107")!
    static let irinaID = UUID(uuidString: "11111111-1111-1111-1111-111111111108")!

    static var allLessons: [Lesson] {
        sophiaLessons + aliceLessons + victoriaLessons + marinaLessons +
        annaLessons + elenaLessons + christinaLessons + irinaLessons
    }

    static let sophiaLessons: [Lesson] = [
        Lesson(
            id: UUID(uuidString: "a1a1a1a1-a1a1-a1a1-a1a1-a1a1a1a1a101")!,
            mentorID: sophiaID,
            title: "Find Your Color Type",
            type: .reading,
            estimatedTime: 5,
            difficulty: .beginner,
            content: "Color types are traditionally divided into four seasons: Spring, Summer, Autumn, and Winter. Each has a unique palette that harmonizes with your skin, hair, and eyes. In this lesson you'll learn how to identify your type and which colors make you glow.",
            videoURL: nil,
            imageNames: [],
            quizQuestions: [
                QuizQuestion(id: UUID(), question: "What are the four classic color types?", options: ["Spring, Summer, Autumn, Winter", "Warm, Cool, Neutral, Mixed", "Light, Dark, Soft, Bright"], correctIndex: 0),
                QuizQuestion(id: UUID(), question: "Why does color type matter?", options: ["It doesn't", "Some colors harmonize with your natural coloring", "Only for makeup"], correctIndex: 1)
            ],
            practiceAssignment: PracticeAssignment(id: UUID(), title: "Photo test", description: "Take a selfie in natural light and note which of your clothes make your skin look fresher.", tip: "Try holding different colored scarves near your face."),
            hasInteractiveElement: true
        ),
        Lesson(
            id: UUID(uuidString: "a1a1a1a1-a1a1-a1a1-a1a1-a1a1a1a1a102")!,
            mentorID: sophiaID,
            title: "Color Wheel and Harmonious Combinations",
            type: .reading,
            estimatedTime: 7,
            difficulty: .beginner,
            content: "The color wheel helps you create outfits that feel balanced. Complementary colors sit opposite each other; analogous colors sit side by side. Triadic schemes use three evenly spaced hues. Start with one dominant color and add one or two accents.",
            videoURL: nil,
            imageNames: [],
            quizQuestions: [
                QuizQuestion(id: UUID(), question: "Complementary colors are:", options: ["Next to each other on the wheel", "Opposite on the wheel", "Same hue, different saturation"], correctIndex: 1)
            ],
            practiceAssignment: PracticeAssignment(id: UUID(), title: "Three outfits", description: "Build three outfits using complementary, analogous, and triadic schemes.", tip: nil),
            hasInteractiveElement: true
        ),
        Lesson(
            id: UUID(uuidString: "a1a1a1a1-a1a1-a1a1-a1a1-a1a1a1a1a103")!,
            mentorID: sophiaID,
            title: "How Color Affects Perception",
            type: .reading,
            estimatedTime: 5,
            difficulty: .intermediate,
            content: "Colors carry psychological meaning: red suggests energy and confidence, blue trust and calm, black formality. Use this knowledge to dress for the impression you want to create in job interviews, dates, or creative meetings.",
            videoURL: nil,
            imageNames: [],
            quizQuestions: nil,
            practiceAssignment: nil,
            hasInteractiveElement: false
        )
    ]

    static let aliceLessons: [Lesson] = [
        Lesson(
            id: UUID(uuidString: "b2b2b2b2-b2b2-b2b2-b2b2-b2b2b2b2b201")!,
            mentorID: aliceID,
            title: "Identify Your Body Type",
            type: .reading,
            estimatedTime: 6,
            difficulty: .beginner,
            content: "Common body types include apple, pear, hourglass, rectangle, and inverted triangle. Each has typical proportions. Knowing yours helps you choose cuts that balance and flatter rather than fight your shape.",
            videoURL: nil,
            imageNames: [],
            quizQuestions: [
                QuizQuestion(id: UUID(), question: "An hourglass shape is characterized by:", options: ["Wider shoulders than hips", "Similar bust and hip with a defined waist", "Wider hips than shoulders"], correctIndex: 1)
            ],
            practiceAssignment: PracticeAssignment(id: UUID(), title: "Silhouette check", description: "Stand in front of a mirror and outline your silhouette. Note shoulders, waist, hips.", tip: "Wear fitted clothes to see the real line."),
            hasInteractiveElement: true
        ),
        Lesson(
            id: UUID(uuidString: "b2b2b2b2-b2b2-b2b2-b2b2-b2b2b2b2b202")!,
            mentorID: aliceID,
            title: "Emphasize Strengths, Soften Concerns",
            type: .reading,
            estimatedTime: 7,
            difficulty: .intermediate,
            content: "Use lines, volume, and detail to draw the eye where you want it. V-necks lengthen; high waists define; A-lines balance hips. Avoid labeling anything as 'flaws'—think in terms of balance and proportion.",
            videoURL: nil,
            imageNames: [],
            quizQuestions: nil,
            practiceAssignment: nil,
            hasInteractiveElement: false
        ),
        Lesson(
            id: UUID(uuidString: "b2b2b2b2-b2b2-b2b2-b2b2-b2b2b2b2b203")!,
            mentorID: aliceID,
            title: "Optical Illusions in Clothing",
            type: .reading,
            estimatedTime: 5,
            difficulty: .intermediate,
            content: "Vertical lines lengthen; horizontal lines widen. Dark colors recede, light colors advance. Use stripes, seams, and color blocking to create the silhouette you want.",
            videoURL: nil,
            imageNames: [],
            quizQuestions: nil,
            practiceAssignment: nil,
            hasInteractiveElement: true
        )
    ]

    static let victoriaLessons: [Lesson] = [
        Lesson(
            id: UUID(uuidString: "c3c3c3c3-c3c3-c3c3-c3c3-c3c3c3c3c301")!,
            mentorID: victoriaID,
            title: "Fashion of the 20th Century by Decade",
            type: .reading,
            estimatedTime: 10,
            difficulty: .beginner,
            content: "From the flapper 1920s to the minimal 1990s, each decade had a distinct silhouette and mood. Understanding this history helps you mix vintage pieces with modern ones and avoid costume-y looks.",
            videoURL: nil,
            imageNames: [],
            quizQuestions: nil,
            practiceAssignment: nil,
            hasInteractiveElement: true
        ),
        Lesson(
            id: UUID(uuidString: "c3c3c3c3-c3c3-c3c3-c3c3-c3c3c3c3c302")!,
            mentorID: victoriaID,
            title: "Wearing Vintage in the Modern World",
            type: .reading,
            estimatedTime: 6,
            difficulty: .intermediate,
            content: "One vintage piece per outfit often works best. Pair a vintage blazer with contemporary jeans, or a modern dress with vintage jewelry. Care and repair are part of the vintage ethic.",
            videoURL: nil,
            imageNames: [],
            quizQuestions: nil,
            practiceAssignment: nil,
            hasInteractiveElement: false
        ),
        Lesson(
            id: UUID(uuidString: "c3c3c3c3-c3c3-c3c3-c3c3-c3c3c3c3c303")!,
            mentorID: victoriaID,
            title: "Cultural Roots of Today's Trends",
            type: .reading,
            estimatedTime: 7,
            difficulty: .advanced,
            content: "Many of today's trends have deep roots: workwear, sportswear, military, subcultures. Knowing where a trend comes from helps you wear it with intention and respect.",
            videoURL: nil,
            imageNames: [],
            quizQuestions: nil,
            practiceAssignment: nil,
            hasInteractiveElement: false
        )
    ]

    static let marinaLessons: [Lesson] = [
        Lesson(
            id: UUID(uuidString: "d4d4d4d4-d4d4-d4d4-d4d4-d4d4d4d4d401")!,
            mentorID: marinaID,
            title: "Natural vs Synthetic Fabrics",
            type: .reading,
            estimatedTime: 6,
            difficulty: .beginner,
            content: "Natural fibers (cotton, wool, silk, linen) breathe and age differently than synthetics (polyester, nylon, elastane). Blends combine properties. Choose based on season, use, and care you're willing to give.",
            videoURL: nil,
            imageNames: [],
            quizQuestions: [
                QuizQuestion(id: UUID(), question: "Which is typically more breathable?", options: ["Polyester", "Cotton", "They are equal"], correctIndex: 1)
            ],
            practiceAssignment: nil,
            hasInteractiveElement: true
        ),
        Lesson(
            id: UUID(uuidString: "d4d4d4d4-d4d4-d4d4-d4d4-d4d4d4d4d402")!,
            mentorID: marinaID,
            title: "How to Judge Construction Quality",
            type: .reading,
            estimatedTime: 5,
            difficulty: .intermediate,
            content: "Check seams, hems, and finishing. Double-stitched seams and reinforced stress points last longer. Fabric weight and weave also signal quality. Price isn't always a reliable indicator.",
            videoURL: nil,
            imageNames: [],
            quizQuestions: nil,
            practiceAssignment: nil,
            hasInteractiveElement: false
        ),
        Lesson(
            id: UUID(uuidString: "d4d4d4d4-d4d4-d4d4-d4d4-d4d4d4d4d403")!,
            mentorID: marinaID,
            title: "Caring for Different Materials",
            type: .reading,
            estimatedTime: 6,
            difficulty: .beginner,
            content: "Read care labels. Wool often needs cold wash or dry clean; silk is delicate; cotton is forgiving. Proper care extends garment life and reduces environmental impact.",
            videoURL: nil,
            imageNames: [],
            quizQuestions: nil,
            practiceAssignment: nil,
            hasInteractiveElement: false
        )
    ]

    static let annaLessons: [Lesson] = [
        Lesson(
            id: UUID(uuidString: "e5e5e5e5-e5e5-e5e5-e5e5-e5e5e5e5e501")!,
            mentorID: annaID,
            title: "Choosing the Right Bag for Your Outfit",
            type: .reading,
            estimatedTime: 5,
            difficulty: .beginner,
            content: "Scale matters: small frames suit smaller bags; large totes can overwhelm. Match formality (structured bag with tailored look, soft bag with casual). Color can match or contrast deliberately.",
            videoURL: nil,
            imageNames: [],
            quizQuestions: nil,
            practiceAssignment: nil,
            hasInteractiveElement: true
        ),
        Lesson(
            id: UUID(uuidString: "e5e5e5e5-e5e5-e5e5-e5e5-e5e5e5e5e502")!,
            mentorID: annaID,
            title: "Jewelry Etiquette: What, When, How Much",
            type: .reading,
            estimatedTime: 6,
            difficulty: .beginner,
            content: "Less is often more. One statement piece or a cohesive set. Match metal tones for a polished look. Consider context: office, evening, casual. Remove when it clashes or overwhelms.",
            videoURL: nil,
            imageNames: [],
            quizQuestions: nil,
            practiceAssignment: nil,
            hasInteractiveElement: false
        ),
        Lesson(
            id: UUID(uuidString: "e5e5e5e5-e5e5-e5e5-e5e5-e5e5e5e5e503")!,
            mentorID: annaID,
            title: "Scarves, Shawls, and Hats",
            type: .reading,
            estimatedTime: 5,
            difficulty: .intermediate,
            content: "Scarves add color and texture. Learn a few knots. Hats frame the face and complete a look. Choose materials and shapes that suit the season and the rest of your outfit.",
            videoURL: nil,
            imageNames: [],
            quizQuestions: nil,
            practiceAssignment: nil,
            hasInteractiveElement: false
        )
    ]

    static let elenaLessons: [Lesson] = [
        Lesson(
            id: UUID(uuidString: "f6f6f6f6-f6f6-f6f6-f6f6-f6f6f6f6f601")!,
            mentorID: elenaID,
            title: "What Is Fast Fashion and Why It's a Problem",
            type: .reading,
            estimatedTime: 6,
            difficulty: .beginner,
            content: "Fast fashion means cheap, quickly produced clothes that encourage overconsumption and generate waste. Environmental and social costs are high. Slowing down and buying less, but better, is a powerful choice.",
            videoURL: nil,
            imageNames: [],
            quizQuestions: nil,
            practiceAssignment: nil,
            hasInteractiveElement: false
        ),
        Lesson(
            id: UUID(uuidString: "f6f6f6f6-f6f6-f6f6-f6f6-f6f6f6f6f602")!,
            mentorID: elenaID,
            title: "Building a Capsule Wardrobe",
            type: .reading,
            estimatedTime: 8,
            difficulty: .intermediate,
            content: "A capsule is a small set of versatile pieces that mix and match. Start with neutrals and one or two accent colors. Add quality basics first, then a few statement items. Fewer pieces, more outfits.",
            videoURL: nil,
            imageNames: [],
            quizQuestions: nil,
            practiceAssignment: PracticeAssignment(id: UUID(), title: "List 10 pieces", description: "Write down 10 pieces that would form the core of your capsule.", tip: "Include at least 2 bottoms and 2 tops that work together."),
            hasInteractiveElement: true
        ),
        Lesson(
            id: UUID(uuidString: "f6f6f6f6-f6f6-f6f6-f6f6-f6f6f6f6f603")!,
            mentorID: elenaID,
            title: "Upcycling and Repair",
            type: .reading,
            estimatedTime: 5,
            difficulty: .beginner,
            content: "Mend, alter, and repurpose instead of discarding. Buttons, hems, and simple patches extend life. Upcycling turns old items into something new. Start with one project.",
            videoURL: nil,
            imageNames: [],
            quizQuestions: nil,
            practiceAssignment: nil,
            hasInteractiveElement: false
        )
    ]

    static let christinaLessons: [Lesson] = [
        Lesson(
            id: UUID(uuidString: "c7c7c7c7-c7c7-c7c7-c7c7-c7c7c7c7c701")!,
            mentorID: christinaID,
            title: "How to Make a Shopping List",
            type: .reading,
            estimatedTime: 5,
            difficulty: .beginner,
            content: "Shop with intention. List gaps in your wardrobe (e.g. 'neutral blazer', 'black trousers') rather than vague wants. Check what you already own. Stick to the list to avoid impulse buys.",
            videoURL: nil,
            imageNames: [],
            quizQuestions: [
                QuizQuestion(id: UUID(), question: "What should your shopping list focus on?", options: ["Vague wants", "Gaps in your wardrobe", "Whatever is on sale"], correctIndex: 1),
                QuizQuestion(id: UUID(), question: "Why stick to the list?", options: ["To avoid impulse buys", "Stores require it", "It doesn't matter"], correctIndex: 0)
            ],
            practiceAssignment: PracticeAssignment(id: UUID(), title: "Write your list", description: "List 3–5 specific gaps in your wardrobe (e.g. 'navy blazer', 'white sneakers'). Check your closet first.", tip: "Be specific: 'black trousers' beats 'something for work'."),
            hasInteractiveElement: true
        ),
        Lesson(
            id: UUID(uuidString: "c7c7c7c7-c7c7-c7c7-c7c7-c7c7c7c7c702")!,
            mentorID: christinaID,
            title: "When and What to Buy on Sale",
            type: .reading,
            estimatedTime: 6,
            difficulty: .intermediate,
            content: "Sales have seasons: end of winter, summer, Black Friday. Buy basics and classics on sale; avoid buying just because it's cheap. Know your size and your list. Quality on sale beats quantity.",
            videoURL: nil,
            imageNames: [],
            quizQuestions: nil,
            practiceAssignment: nil,
            hasInteractiveElement: false
        ),
        Lesson(
            id: UUID(uuidString: "c7c7c7c7-c7c7-c7c7-c7c7-c7c7c7c7c703")!,
            mentorID: christinaID,
            title: "Investment Pieces: What's Worth the Price",
            type: .reading,
            estimatedTime: 6,
            difficulty: .intermediate,
            content: "Coats, shoes, bags, and tailored pieces often justify higher cost: they get heavy use and define your look. Choose timeless cuts and good materials. One great piece can outlast many cheap ones.",
            videoURL: nil,
            imageNames: [],
            quizQuestions: nil,
            practiceAssignment: nil,
            hasInteractiveElement: false
        )
    ]

    static let irinaLessons: [Lesson] = [
        Lesson(
            id: UUID(uuidString: "18181818-1818-1818-1818-181818181801")!,
            mentorID: irinaID,
            title: "How Clothes Affect Mood and Confidence",
            type: .reading,
            estimatedTime: 5,
            difficulty: .beginner,
            content: "What you wear can change how you feel and how you act. Enclothed cognition is real: dressing for the role can boost performance. Use this to your advantage on important days.",
            videoURL: nil,
            imageNames: [],
            quizQuestions: nil,
            practiceAssignment: nil,
            hasInteractiveElement: false
        ),
        Lesson(
            id: UUID(uuidString: "18181818-1818-1818-1818-181818181802")!,
            mentorID: irinaID,
            title: "Personal Style as a Brand",
            type: .reading,
            estimatedTime: 6,
            difficulty: .intermediate,
            content: "Your style can communicate consistency and identity. Develop a few signature elements—a color, a silhouette, an accessory—that feel like you. You don't need to be loud; coherence is key.",
            videoURL: nil,
            imageNames: [],
            quizQuestions: nil,
            practiceAssignment: nil,
            hasInteractiveElement: false
        ),
        Lesson(
            id: UUID(uuidString: "18181818-1818-1818-1818-181818181803")!,
            mentorID: irinaID,
            title: "Dress Codes and Social Situations",
            type: .reading,
            estimatedTime: 6,
            difficulty: .beginner,
            content: "Formal, business casual, smart casual, and casual each have unwritten rules. When in doubt, slightly overdress. Adapt to context: office, wedding, interview, creative field.",
            videoURL: nil,
            imageNames: [],
            quizQuestions: [
                QuizQuestion(id: UUID(), question: "When unsure about dress code, it's usually better to:", options: ["Underdress", "Overdress slightly", "Ask and then match exactly"], correctIndex: 1)
            ],
            practiceAssignment: nil,
            hasInteractiveElement: true
        )
    ]
}
