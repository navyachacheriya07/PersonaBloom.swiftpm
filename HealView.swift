// MARK: - HealView.swift

import SwiftUI

struct HealView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Header
                VStack(spacing: 12) {
                    Text("💛")
                        .font(.system(size: 60))
                    
                    Text("Emotional Healing")
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text("What do you need support with right now?")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                }
                .padding(.top, 20)
                
                // Healing options
                VStack(spacing: 12) {
                    ForEach(HealEventType.allCases) { eventType in
                        NavigationLink(destination: HealingDetailView(eventType: eventType)) {
                            HealOptionCard(eventType: eventType)
                        }
                    }
                }
                .padding(.horizontal)
                
                Spacer(minLength: 20)
            }
        }
        .background(
            LinearGradient(
                colors: [Theme.background, Theme.accent.opacity(0.1)],
                startPoint: .top,
                endPoint: .bottom
            )
        )
        .navigationTitle("Heal Mode")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct HealOptionCard: View {
    let eventType: HealEventType
    
    var body: some View {
        HStack {
            Text(icon)
                .font(.title2)
                .frame(width: 50)
            
            Text(eventType.rawValue)
                .font(.headline)
                .foregroundColor(.black)
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(Theme.cornerRadius)
        .shadow(color: Theme.shadowColor, radius: Theme.shadowRadius, x: 0, y: 4)
    }
    
    private var icon: String {
        switch eventType {
        case .ignored: return "👁️"
        case .rejected: return "💔"
        case .anxious: return "😰"
        case .overthinking: return "🌀"
        case .argument: return "💢"
        case .lonely: return "🌙"
        case .mistake: return "🤦"
        }
    }
}
