// MARK: - DataManager.swift

import Foundation
import SwiftUI

class DataManager {
    nonisolated(unsafe) static let shared = DataManager()
    
    private init() {}
    
    func loadDailySession() -> DailySession {
        let tasks = [
            Task(
                type: .gesture,
                title: "Power Pose Practice",
                description: "Stand with your feet shoulder-width apart, hands on hips. Hold for 2 minutes.",
                xpReward: 50
            ),
            Task(
                type: .speaking,
                title: "Voice Confidence",
                description: "Record yourself speaking clearly: 'I communicate with confidence and clarity.'",
                xpReward: 50
            ),
            Task(
                type: .mindset,
                title: "Reframe Negative Thought",
                description: "Someone didn't reply to your message. Which mindset is healthiest?",
                xpReward: 50
            ),
            Task(
                type: .emotion,
                title: "Recognize the Feeling",
                description: "Look at the expression and identify the emotion being displayed.",
                xpReward: 50
            ),
            Task(
                type: .social,
                title: "Networking Scenario",
                description: "You're at a gathering and see someone standing alone. What do you do?",
                xpReward: 50
            ),
            Task(
                type: .confidence,
                title: "Real-World Action",
                description: "Make eye contact and smile at 3 people today.",
                xpReward: 50
            )
        ]
        
        return DailySession(id: UUID(), tasks: tasks, date: Date())
    }
    
    func healingContent(for eventType: HealEventType) -> HealingContent {
        switch eventType {
        case .ignored:
            return HealingContent(
                eventType: eventType,
                reframes: [
                    "People have their own struggles and distractions",
                    "Not everything is about you — and that's okay",
                    "Your worth isn't determined by others' attention"
                ],
                actions: [
                    "Reach out to someone who makes you feel seen",
                    "Do something kind for yourself",
                    "Write down 3 things you're proud of today"
                ],
                breathingDuration: 60
            )
            
        case .rejected:
            return HealingContent(
                eventType: eventType,
                reframes: [
                    "Rejection redirects you to better opportunities",
                    "This wasn't aligned with your path",
                    "Every 'no' brings you closer to the right 'yes'"
                ],
                actions: [
                    "List 3 times rejection protected you",
                    "Plan something you're excited about",
                    "Connect with someone who supports you"
                ],
                breathingDuration: 90
            )
            
        case .anxious:
            return HealingContent(
                eventType: eventType,
                reframes: [
                    "Anxiety is just energy — you can redirect it",
                    "Your body is trying to protect you, not harm you",
                    "This feeling is temporary and will pass"
                ],
                actions: [
                    "Name 5 things you can see right now",
                    "Do 10 jumping jacks to release the energy",
                    "Write down the worst case scenario, then the best"
                ],
                breathingDuration: 120
            )
            
        case .overthinking:
            return HealingContent(
                eventType: eventType,
                reframes: [
                    "Thinking won't change the outcome, action will",
                    "You're replaying to understand, not to solve",
                    "Your mind is trying to protect you from uncertainty"
                ],
                actions: [
                    "Set a 5-minute timer to think, then move on",
                    "Write it all out, then close the notebook",
                    "Do something physical to shift your state"
                ],
                breathingDuration: 90
            )
            
        case .argument:
            return HealingContent(
                eventType: eventType,
                reframes: [
                    "Conflict can strengthen relationships if handled well",
                    "You both have valid perspectives",
                    "Disagreement doesn't mean disconnection"
                ],
                actions: [
                    "Take space before responding",
                    "Ask yourself: What do I need? What do they need?",
                    "Focus on resolution, not being right"
                ],
                breathingDuration: 60
            )
            
        case .lonely:
            return HealingContent(
                eventType: eventType,
                reframes: [
                    "Solitude can be healing, not just isolating",
                    "You're learning to enjoy your own company",
                    "Connection is available when you're ready"
                ],
                actions: [
                    "Send a message to someone you appreciate",
                    "Join a community or group aligned with your interests",
                    "Do something creative just for you"
                ],
                breathingDuration: 90
            )
            
        case .mistake:
            return HealingContent(
                eventType: eventType,
                reframes: [
                    "Mistakes are proof you're trying and growing",
                    "Everyone makes mistakes — it's human",
                    "What matters is how you respond, not the mistake itself"
                ],
                actions: [
                    "Apologize if needed, then let it go",
                    "Ask: What did I learn?",
                    "Show yourself the compassion you'd show a friend"
                ],
                breathingDuration: 60
            )
        }
    }
    
    func getGrowthMetrics() -> [GrowthMetric] {
        return [
            GrowthMetric(name: "Confidence", value: 0.75, icon: "💪", color: Theme.primary),
            GrowthMetric(name: "Communication", value: 0.65, icon: "💬", color: Theme.secondary),
            GrowthMetric(name: "Calmness", value: 0.80, icon: "🧘", color: Theme.accent)
        ]
    }
    
    func getSkillWorlds() -> [SkillWorld] {
        return [
            SkillWorld(
                name: "Confidence",
                icon: "💪",
                color: Theme.primary,
                nodes: [
                    SkillNode(name: "Self-Trust", isUnlocked: true, requiredLevel: 1),
                    SkillNode(name: "Body Language", isUnlocked: true, requiredLevel: 2),
                    SkillNode(name: "Voice Power", isUnlocked: false, requiredLevel: 3),
                    SkillNode(name: "Presence", isUnlocked: false, requiredLevel: 5)
                ]
            ),
            SkillWorld(
                name: "Communication",
                icon: "💬",
                color: Theme.secondary,
                nodes: [
                    SkillNode(name: "Active Listening", isUnlocked: true, requiredLevel: 1),
                    SkillNode(name: "Clear Expression", isUnlocked: false, requiredLevel: 2),
                    SkillNode(name: "Empathy", isUnlocked: false, requiredLevel: 4),
                    SkillNode(name: "Conflict Resolution", isUnlocked: false, requiredLevel: 6)
                ]
            ),
            SkillWorld(
                name: "Emotional Intelligence",
                icon: "🧠",
                color: Theme.accent,
                nodes: [
                    SkillNode(name: "Self-Awareness", isUnlocked: true, requiredLevel: 1),
                    SkillNode(name: "Emotion Regulation", isUnlocked: false, requiredLevel: 3),
                    SkillNode(name: "Social Awareness", isUnlocked: false, requiredLevel: 5),
                    SkillNode(name: "Relationship Management", isUnlocked: false, requiredLevel: 7)
                ]
            ),
            SkillWorld(
                name: "Social Skills",
                icon: "👥",
                color: Theme.primary,
                nodes: [
                    SkillNode(name: "Small Talk", isUnlocked: false, requiredLevel: 2),
                    SkillNode(name: "Networking", isUnlocked: false, requiredLevel: 4),
                    SkillNode(name: "Influence", isUnlocked: false, requiredLevel: 6),
                    SkillNode(name: "Leadership", isUnlocked: false, requiredLevel: 8)
                ]
            ),
            SkillWorld(
                name: "Discipline",
                icon: "🎯",
                color: Theme.secondary,
                nodes: [
                    SkillNode(name: "Consistency", isUnlocked: false, requiredLevel: 2),
                    SkillNode(name: "Focus", isUnlocked: false, requiredLevel: 4),
                    SkillNode(name: "Resilience", isUnlocked: false, requiredLevel: 6),
                    SkillNode(name: "Mastery", isUnlocked: false, requiredLevel: 9)
                ]
            ),
            SkillWorld(
                name: "Positive Thinking",
                icon: "✨",
                color: Theme.accent,
                nodes: [
                    SkillNode(name: "Gratitude", isUnlocked: true, requiredLevel: 1),
                    SkillNode(name: "Reframing", isUnlocked: false, requiredLevel: 3),
                    SkillNode(name: "Optimism", isUnlocked: false, requiredLevel: 5),
                    SkillNode(name: "Growth Mindset", isUnlocked: false, requiredLevel: 7)
                ]
            )
        ]
    }
}
