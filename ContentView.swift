// MARK: - ContentView.swift

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var progress: ProgressViewModel
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Avatar
                    AvatarView(stage: progress.avatarStage)
                        .frame(height: 200)
                        .padding(.top, 20)
                    
                    // Stats Cards
                    HStack(spacing: 16) {
                        StatCard(title: "XP", value: "\(progress.xp)", color: Theme.primary)
                        StatCard(title: "Level", value: "\(progress.level)", color: Theme.secondary)
                        StatCard(title: "Streak", value: "\(progress.streak) 🔥", color: Theme.accent)
                    }
                    .padding(.horizontal)
                    
                    // Daily Progress
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Today's Progress")
                            .font(.headline)
                            .foregroundColor(.gray)
                        
                        GeometryReader { geometry in
                            ZStack(alignment: .leading) {
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color.gray.opacity(0.2))
                                
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(LinearGradient(
                                        colors: [Theme.primary, Theme.secondary],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    ))
                                    .frame(width: geometry.size.width * progress.dailyProgress)
                            }
                        }
                        .frame(height: 12)
                        
                        Text("\(Int(progress.dailyProgress * 100))% Complete")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                    .padding(.horizontal)
                    
                    // Action Buttons
                    VStack(spacing: 12) {
                        NavigationLink(destination: DailySessionView()) {
                            ActionButton(
                                title: "Start Daily Session",
                                icon: "🌱",
                                gradient: [Theme.primary, Theme.secondary]
                            )
                        }
                        
                        NavigationLink(destination: HealView()) {
                            ActionButton(
                                title: "Heal Mode",
                                icon: "💛",
                                gradient: [Theme.accent, Theme.primary]
                            )
                        }
                        
                        NavigationLink(destination: GrowthView()) {
                            ActionButton(
                                title: "My Growth",
                                icon: "📊",
                                gradient: [Theme.secondary, Theme.accent]
                            )
                        }
                        
                        NavigationLink(destination: SkillTreeView()) {
                            ActionButton(
                                title: "Skill Tree",
                                icon: "🎒",
                                gradient: [Theme.primary, Theme.accent]
                            )
                        }
                        
                        NavigationLink(destination: MirrorPracticeView()) {
                            ActionButton(
                                title: "Mirror Practice",
                                icon: "🪞",
                                gradient: [Theme.secondary, Theme.primary]
                            )
                        }
                        
                        NavigationLink(destination: HumanDefaultsView()) {
                            ActionButton(
                                title: "Human Defaults",
                                icon: "🧠",
                                gradient: [Theme.accent, Theme.secondary]
                            )
                        }
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 20)
                }
            }
            .background(Theme.background)
            .navigationTitle("PersonaBloom")
        }
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 8) {
            Text(value)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(color)
            
            Text(title)
                .font(.caption)
                .foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
    }
}

struct ActionButton: View {
    let title: String
    let icon: String
    let gradient: [Color]
    
    var body: some View {
        HStack {
            Text(icon)
                .font(.title2)
            
            Text(title)
                .font(.headline)
                .foregroundColor(.white)
            
            Spacer()
        }
        .padding()
        .background(
            LinearGradient(
                colors: gradient,
                startPoint: .leading,
                endPoint: .trailing
            )
        )
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.1), radius: 8, x: 0, y: 4)
    }
}
