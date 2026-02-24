// MARK: - MirrorPracticeView.swift

import SwiftUI

struct MirrorPracticeView: View {
    @State private var isPracticing = false
    @State private var practiceTime: Int = 0
    @State private var timer: Timer?
    
    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                // Header
                VStack(spacing: 12) {
                    Text("🪞")
                        .font(.system(size: 60))
                    
                    Text("Mirror Practice")
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text("Build confidence by practicing with yourself")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                }
                .padding(.top, 20)
                
                // Camera placeholder
                VStack(spacing: 16) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 24)
                            .fill(
                                LinearGradient(
                                    colors: [Theme.primary.opacity(0.3), Theme.secondary.opacity(0.3)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(height: 300)
                        
                        VStack(spacing: 12) {
                            Image(systemName: "camera.fill")
                                .font(.system(size: 50))
                                .foregroundColor(.white)
                            
                            Text("Camera Preview")
                                .font(.headline)
                                .foregroundColor(.white)
                            
                            Text("(Front camera would appear here)")
                                .font(.caption)
                                .foregroundColor(.white.opacity(0.8))
                        }
                    }
                    
                    if isPracticing {
                        Text("\(formatTime(practiceTime))")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(Theme.primary)
                    }
                }
                .padding(.horizontal)
                
                // Instructions
                VStack(alignment: .leading, spacing: 16) {
                    Text("Practice Guidelines")
                        .font(.headline)
                    
                    InstructionRow(icon: "😊", text: "Smile gently and naturally")
                    InstructionRow(icon: "👁️", text: "Make eye contact with yourself")
                    InstructionRow(icon: "🧍", text: "Maintain confident posture")
                    InstructionRow(icon: "💬", text: "Practice speaking affirmations")
                    InstructionRow(icon: "🌟", text: "Notice your energy and presence")
                }
                .padding()
                .background(Color.white)
                .cornerRadius(Theme.cardCornerRadius)
                .shadow(color: Theme.shadowColor, radius: Theme.shadowRadius, x: 0, y: 4)
                .padding(.horizontal)
                
                // Affirmations
                VStack(alignment: .leading, spacing: 16) {
                    Text("Try Saying:")
                        .font(.headline)
                    
                    VStack(spacing: 12) {
                        AffirmationCard(text: "I am confident and capable")
                        AffirmationCard(text: "I communicate with clarity")
                        AffirmationCard(text: "I am worthy of respect")
                        AffirmationCard(text: "I trust myself")
                    }
                }
                .padding()
                .background(Color.white)
                .cornerRadius(Theme.cardCornerRadius)
                .shadow(color: Theme.shadowColor, radius: Theme.shadowRadius, x: 0, y: 4)
                .padding(.horizontal)
                
                // Control button
                Button(action: togglePractice) {
                    HStack {
                        Spacer()
                        
                        Image(systemName: isPracticing ? "stop.circle.fill" : "play.circle.fill")
                            .font(.title3)
                        
                        Text(isPracticing ? "Stop Practice" : "Start Practice")
                            .font(.headline)
                        
                        Spacer()
                    }
                    .foregroundColor(.white)
                    .padding()
                    .background(
                        LinearGradient(
                            colors: isPracticing ? [Color.red, Color.orange] : [Theme.primary, Theme.secondary],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(Theme.cornerRadius)
                }
                .padding(.horizontal)
                
                Spacer(minLength: 20)
            }
            .padding(.vertical)
        }
        .background(Theme.background)
        .navigationTitle("Mirror Practice")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private func togglePractice() {
        isPracticing.toggle()
        
        if isPracticing {
            practiceTime = 0
            timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
                practiceTime += 1
            }
            
            // Haptic
            let generator = UIImpactFeedbackGenerator(style: .medium)
            generator.impactOccurred()
        } else {
            timer?.invalidate()
            timer = nil
            
            // Haptic
            let generator = UINotificationFeedbackGenerator()
            generator.notificationOccurred(.success)
        }
    }
    
    private func formatTime(_ seconds: Int) -> String {
        let mins = seconds / 60
        let secs = seconds % 60
        return String(format: "%02d:%02d", mins, secs)
    }
}

struct InstructionRow: View {
    let icon: String
    let text: String
    
    var body: some View {
        HStack(spacing: 12) {
            Text(icon)
                .font(.title3)
            
            Text(text)
                .font(.subheadline)
                .foregroundColor(.black.opacity(0.8))
        }
    }
}

struct AffirmationCard: View {
    let text: String
    
    var body: some View {
        HStack {
            Text("💭")
            
            Text(text)
                .font(.subheadline)
                .foregroundColor(.black.opacity(0.7))
            
            Spacer()
        }
        .padding()
        .background(Theme.primary.opacity(0.1))
        .cornerRadius(12)
    }
}
