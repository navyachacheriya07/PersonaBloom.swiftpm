// MARK: - HealingDetailView.swift

import SwiftUI

struct HealingDetailView: View {
    let eventType: HealEventType
    @State private var showBreathing = true
    @State private var journalText = ""
    
    private var content: HealingContent {
        DataManager.shared.healingContent(for: eventType)
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                if showBreathing {
                    // Breathing section
                    VStack(spacing: 20) {
                        Text("Take a moment to breathe")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        BreathingAnimationView()
                            .frame(height: 250)
                        
                        Button(action: {
                            withAnimation {
                                showBreathing = false
                            }
                        }) {
                            Text("Continue")
                                .font(.headline)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Theme.primary)
                                .cornerRadius(Theme.cornerRadius)
                        }
                        .padding(.horizontal)
                    }
                } else {
                    // Healing content
                    VStack(spacing: 24) {
                        // Reframes
                        VStack(alignment: .leading, spacing: 16) {
                            Text("🧠 Gentle Reframes")
                                .font(.title3)
                                .fontWeight(.semibold)
                            
                            ForEach(content.reframes, id: \.self) { reframe in
                                HStack(alignment: .top, spacing: 12) {
                                    Circle()
                                        .fill(Theme.accent)
                                        .frame(width: 8, height: 8)
                                        .offset(y: 6)
                                    
                                    Text(reframe)
                                        .font(.body)
                                        .foregroundColor(.black.opacity(0.8))
                                }
                            }
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(Theme.cardCornerRadius)
                        .shadow(color: Theme.shadowColor, radius: Theme.shadowRadius, x: 0, y: 4)
                        
                        // Actions
                        VStack(alignment: .leading, spacing: 16) {
                            Text("🌱 What You Can Do")
                                .font(.title3)
                                .fontWeight(.semibold)
                            
                            ForEach(content.actions, id: \.self) { action in
                                HStack(alignment: .top, spacing: 12) {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundColor(Theme.secondary)
                                    
                                    Text(action)
                                        .font(.body)
                                        .foregroundColor(.black.opacity(0.8))
                                }
                            }
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(Theme.cardCornerRadius)
                        .shadow(color: Theme.shadowColor, radius: Theme.shadowRadius, x: 0, y: 4)
                        
                        // Journal
                        VStack(alignment: .leading, spacing: 12) {
                            Text("✍️ Your Thoughts")
                                .font(.title3)
                                .fontWeight(.semibold)
                            
                            TextEditor(text: $journalText)
                                .frame(minHeight: 120)
                                .padding(8)
                                .background(Color.gray.opacity(0.1))
                                .cornerRadius(12)
                                .overlay(
                                    Group {
                                        if journalText.isEmpty {
                                            Text("Write about how you're feeling...")
                                                .foregroundColor(.gray)
                                                .padding(.leading, 12)
                                                .padding(.top, 16)
                                                .allowsHitTesting(false)
                                        }
                                    },
                                    alignment: .topLeading
                                )
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(Theme.cardCornerRadius)
                        .shadow(color: Theme.shadowColor, radius: Theme.shadowRadius, x: 0, y: 4)
                    }
                    .padding(.horizontal)
                }
            }
            .padding(.vertical)
        }
        .background(
            LinearGradient(
                colors: [Theme.accent.opacity(0.1), Theme.primary.opacity(0.1)],
                startPoint: .top,
                endPoint: .bottom
            )
        )
        .navigationTitle(eventType.rawValue)
        .navigationBarTitleDisplayMode(.inline)
    }
}
