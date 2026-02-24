// MARK: - Models.swift

import Foundation

enum TaskType: String, CaseIterable, Codable {
    case gesture = "Gesture & Body Language"
    case speaking = "Speaking Practice"
    case mindset = "Mindset Reframe"
    case emotion = "Emotion Recognition"
    case social = "Social Scenario"
    case confidence = "Confidence Action"
}

struct Task: Identifiable, Codable {
    var id: UUID
    let type: TaskType
    let title: String
    let description: String
    var isCompleted: Bool
    let xpReward: Int
    
    enum CodingKeys: String, CodingKey {
        case id, type, title, description, isCompleted, xpReward
    }
    
    init(id: UUID = UUID(), type: TaskType, title: String, description: String, isCompleted: Bool = false, xpReward: Int = 50) {
        self.id = id
        self.type = type
        self.title = title
        self.description = description
        self.isCompleted = isCompleted
        self.xpReward = xpReward
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(UUID.self, forKey: .id)
        type = try container.decode(TaskType.self, forKey: .type)
        title = try container.decode(String.self, forKey: .title)
        description = try container.decode(String.self, forKey: .description)
        isCompleted = try container.decode(Bool.self, forKey: .isCompleted)
        xpReward = try container.decode(Int.self, forKey: .xpReward)
    }
}

struct DailySession: Identifiable, Codable {
    let id: UUID
    var tasks: [Task]
    let date: Date
    
    var completedTasks: Int {
        tasks.filter { $0.isCompleted }.count
    }
    
    var progress: Double {
        Double(completedTasks) / Double(tasks.count)
    }
}

struct UserProgress: Codable {
    var xp: Int
    var level: Int
    var streak: Int
    var totalSessionsCompleted: Int
}

enum HealEventType: String, CaseIterable, Identifiable {
    case ignored = "Feeling Ignored"
    case rejected = "Rejection"
    case anxious = "Anxious"
    case overthinking = "Overthinking"
    case argument = "After an Argument"
    case lonely = "Feeling Lonely"
    case mistake = "Made a Mistake"
    
    var id: String { rawValue }
}

struct HealingContent: Identifiable {
    let id = UUID()
    let eventType: HealEventType
    let reframes: [String]
    let actions: [String]
    let breathingDuration: Int
}

struct HumanDefaultsProfile: Codable {
    var boundaries: String
    var communicationStyle: String
    var emotionalNeeds: String
    var decisionPreferences: String
}

struct SkillWorld: Identifiable {
    let id = UUID()
    let name: String
    let icon: String
    let color: Color
    let nodes: [SkillNode]
}

struct SkillNode: Identifiable {
    let id = UUID()
    let name: String
    var isUnlocked: Bool
    let requiredLevel: Int
}

struct GrowthMetric: Identifiable {
    let id = UUID()
    let name: String
    let value: Double
    let icon: String
    let color: Color
}

import SwiftUI

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
