// MARK: - HumanDefaultsView.swift

import SwiftUI

struct HumanDefaultsView: View {
    @AppStorage("boundaries") private var boundaries = ""
    @AppStorage("communicationStyle") private var communicationStyle = ""
    @AppStorage("emotionalNeeds") private var emotionalNeeds = ""
    @AppStorage("decisionPreferences") private var decisionPreferences = ""
    
    @State private var showSavedMessage = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                // Header
                VStack(spacing: 12) {
                    Text("🧠")
                        .font(.system(size: 60))
                    
                    Text("Human Defaults")
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text("Define how you want to be treated when you can't speak for yourself")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
                .padding(.top, 20)
                
                // Sections
                VStack(spacing: 24) {
                    DefaultSection(
                        title: "My Boundaries",
                        icon: "🛡️",
                        placeholder: "What are your non-negotiables?\nExample: I need personal space when overwhelmed.",
                        text: $boundaries
                    )
                    
                    DefaultSection(
                        title: "Communication Style",
                        icon: "💬",
                        placeholder: "How do you prefer to communicate?\nExample: I prefer direct, honest conversations.",
                        text: $communicationStyle
                    )
                    
                    DefaultSection(
                        title: "Emotional Needs",
                        icon: "💛",
                        placeholder: "What do you need emotionally?\nExample: I need reassurance and patience.",
                        text: $emotionalNeeds
                    )
                    
                    DefaultSection(
                        title: "Decision Making",
                        icon: "🤔",
                        placeholder: "How do you make decisions?\nExample: I need time to think before deciding.",
                        text: $decisionPreferences
                    )
                }
                .padding(.horizontal)
                
                // Save button
                Button(action: saveDefaults) {
                    HStack {
                        Spacer()
                        
                        if showSavedMessage {
                            Image(systemName: "checkmark.circle.fill")
                                .font(.title3)
                            
                            Text("Saved!")
                        } else {
                            Image(systemName: "square.and.arrow.down.fill")
                                .font(.title3)
                            
                            Text("Save My Defaults")
                        }
                        
                        Spacer()
                    }
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding()
                    .background(
                        LinearGradient(
                            colors: showSavedMessage ? [Color.green, Color.green.opacity(0.8)] : [Theme.primary, Theme.secondary],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(Theme.cornerRadius)
                }
                .padding(.horizontal)
                
                // Info box
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Image(systemName: "info.circle.fill")
                            .foregroundColor(Theme.primary)
                        
                        Text("Why This Matters")
                            .font(.headline)
                    }
                    
                    Text("Defining your defaults helps you understand yourself better and communicate your needs clearly to others. This is your personal operating manual.")
                        .font(.subheadline)
                        .foregroundColor(.black.opacity(0.7))
                }
                .padding()
                .background(Theme.primary.opacity(0.1))
                .cornerRadius(Theme.cornerRadius)
                .padding(.horizontal)
                
                Spacer(minLength: 20)
            }
            .padding(.vertical)
        }
        .background(Theme.background)
        .navigationTitle("Human Defaults")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private func saveDefaults() {
        // Values are automatically saved via @AppStorage
        withAnimation {
            showSavedMessage = true
        }
        
        // Haptic
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.success)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
            withAnimation {
                showSavedMessage = false
            }
        }
    }
}

struct DefaultSection: View {
    let title: String
    let icon: String
    let placeholder: String
    @Binding var text: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(icon)
                    .font(.title2)
                
                Text(title)
                    .font(.headline)
            }
            
            TextEditor(text: $text)
                .frame(minHeight: 100)
                .padding(12)
                .background(Color.white)
                .cornerRadius(12)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.gray.opacity(0.2), lineWidth: 1)
                )
                .overlay(
                    Group {
                        if text.isEmpty {
                            Text(placeholder)
                                .foregroundColor(.gray.opacity(0.6))
                                .font(.subheadline)
                                .padding(.leading, 16)
                                .padding(.top, 20)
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
}
