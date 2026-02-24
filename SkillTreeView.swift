// MARK: - SkillTreeView.swift

import SwiftUI

struct SkillTreeView: View {
    @EnvironmentObject var progress: ProgressViewModel
    
    private var skillWorlds = DataManager.shared.getSkillWorlds()
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Header
                VStack(spacing: 8) {
                    Text("🎒")
                        .font(.system(size: 50))
                    
                    Text("Skill Tree")
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text("Level \(progress.level)")
                        .font(.headline)
                        .foregroundColor(Theme.primary)
                }
                .padding(.top, 20)
                
                // Skill worlds
                ForEach(skillWorlds) { world in
                    SkillWorldCard(world: world, userLevel: progress.level)
                        .padding(.horizontal)
                }
                
                Spacer(minLength: 20)
            }
            .padding(.vertical)
        }
        .background(Theme.background)
        .navigationTitle("Skill Tree")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct SkillWorldCard: View {
    let world: SkillWorld
    let userLevel: Int
    @State private var isExpanded = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Header
            Button(action: {
                withAnimation(.spring()) {
                    isExpanded.toggle()
                }
            }) {
                HStack {
                    Text(world.icon)
                        .font(.title2)
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(world.name)
                            .font(.headline)
                            .foregroundColor(.black)
                        
                        Text("\(unlockedCount)/\(world.nodes.count) unlocked")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                    
                    Spacer()
                    
                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                        .foregroundColor(.gray)
                }
            }
            
            if isExpanded {
                // Skill nodes
                VStack(spacing: 12) {
                    ForEach(world.nodes) { node in
                        SkillNodeView(node: node, userLevel: userLevel, color: world.color)
                    }
                }
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(Theme.cardCornerRadius)
        .shadow(color: Theme.shadowColor, radius: Theme.shadowRadius, x: 0, y: 4)
    }
    
    private var unlockedCount: Int {
        world.nodes.filter { $0.isUnlocked || userLevel >= $0.requiredLevel }.count
    }
}

struct SkillNodeView: View {
    let node: SkillNode
    let userLevel: Int
    let color: Color
    
    private var isAccessible: Bool {
        node.isUnlocked || userLevel >= node.requiredLevel
    }
    
    var body: some View {
        HStack {
            // Status circle
            ZStack {
                Circle()
                    .fill(isAccessible ? color : Color.gray.opacity(0.3))
                    .frame(width: 40, height: 40)
                
                if isAccessible {
                    Image(systemName: "checkmark")
                        .foregroundColor(.white)
                        .fontWeight(.bold)
                } else {
                    Image(systemName: "lock.fill")
                        .foregroundColor(.gray)
                        .font(.caption)
                }
            }
            
            VStack(alignment: .leading, spacing: 2) {
                Text(node.name)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundColor(isAccessible ? .black : .gray)
                
                Text("Level \(node.requiredLevel)")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            
            Spacer()
        }
        .padding(12)
        .background(isAccessible ? color.opacity(0.1) : Color.gray.opacity(0.05))
        .cornerRadius(12)
    }
}
