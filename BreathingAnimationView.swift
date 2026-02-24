// MARK: - BreathingAnimationView.swift

import SwiftUI

struct BreathingAnimationView: View {
    @State private var isExpanded = false
    @State private var phase: BreathingPhase = .inhale
    
    enum BreathingPhase {
        case inhale, hold, exhale, pause
        
        var instruction: String {
            switch self {
            case .inhale: return "Breathe In"
            case .hold: return "Hold"
            case .exhale: return "Breathe Out"
            case .pause: return "Pause"
            }
        }
        
        var duration: Double {
            switch self {
            case .inhale: return 4.0
            case .hold: return 2.0
            case .exhale: return 6.0
            case .pause: return 2.0
            }
        }
        
        var next: BreathingPhase {
            switch self {
            case .inhale: return .hold
            case .hold: return .exhale
            case .exhale: return .pause
            case .pause: return .inhale
            }
        }
    }
    
    var body: some View {
        VStack(spacing: 32) {
            // Breathing circle
            ZStack {
                // Outer glow
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [
                                Theme.primary.opacity(0.3),
                                Theme.secondary.opacity(0.2),
                                Color.clear
                            ],
                            center: .center,
                            startRadius: 50,
                            endRadius: isExpanded ? 150 : 100
                        )
                    )
                    .frame(width: isExpanded ? 220 : 140, height: isExpanded ? 220 : 140)
                    .blur(radius: 10)
                
                // Main circle
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [Theme.primary, Theme.secondary, Theme.accent],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: isExpanded ? 180 : 120, height: isExpanded ? 180 : 120)
                
                // Inner circle
                Circle()
                    .fill(Color.white.opacity(0.3))
                    .frame(width: isExpanded ? 140 : 90, height: isExpanded ? 140 : 90)
                
                // Center dot
                Circle()
                    .fill(Color.white)
                    .frame(width: 20, height: 20)
            }
            
            // Instruction text
            VStack(spacing: 8) {
                Text(phase.instruction)
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundColor(Theme.primary)
                
                Text("Follow the circle")
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
        }
        .onAppear {
            startBreathing()
        }
    }
    
    private func startBreathing() {
        animatePhase()
    }
    
    private func animatePhase() {
        let currentPhase = phase
        
        withAnimation(.easeInOut(duration: currentPhase.duration)) {
            if currentPhase == .inhale || currentPhase == .hold {
                isExpanded = true
            } else {
                isExpanded = false
            }
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + currentPhase.duration) {
            phase = currentPhase.next
            animatePhase()
        }
    }
}
