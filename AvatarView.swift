// MARK: - AvatarView.swift

import SwiftUI

struct AvatarView: View {
    let stage: Int
    @State private var isAnimating = false
    @State private var isBlinking = false
    
    var body: some View {
        ZStack {
            // Background glow
            Circle()
                .fill(
                    RadialGradient(
                        colors: [Theme.primary.opacity(0.3), Color.clear],
                        center: .center,
                        startRadius: 50,
                        endRadius: 150
                    )
                )
                .frame(width: 200, height: 200)
                .scaleEffect(isAnimating ? 1.1 : 1.0)
            
            // Avatar based on stage
            Group {
                if stage == 0 {
                    PlantAvatar()
                } else if stage <= 3 {
                    BlobAvatar(isBlinking: isBlinking)
                } else if stage <= 5 {
                    BearAvatar(isBlinking: isBlinking)
                } else {
                    EvolvedAvatar(isBlinking: isBlinking)
                }
            }
            .scaleEffect(isAnimating ? 1.05 : 1.0)
        }
        .onAppear {
            withAnimation(Animation.easeInOut(duration: 2.0).repeatForever(autoreverses: true)) {
                isAnimating = true
            }
            
            // Blinking animation
            Timer.scheduledTimer(withTimeInterval: 3.0, repeats: true) { _ in
                withAnimation(.easeInOut(duration: 0.2)) {
                    isBlinking = true
                }
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        isBlinking = false
                    }
                }
            }
        }
    }
}

struct PlantAvatar: View {
    var body: some View {
        VStack(spacing: 0) {
            // Leaves
            HStack(spacing: -10) {
                Circle()
                    .fill(LinearGradient(colors: [Color.green, Color.green.opacity(0.7)], startPoint: .top, endPoint: .bottom))
                    .frame(width: 40, height: 40)
                    .offset(x: -5, y: 10)
                
                Circle()
                    .fill(LinearGradient(colors: [Color.green, Color.green.opacity(0.7)], startPoint: .top, endPoint: .bottom))
                    .frame(width: 40, height: 40)
                    .offset(x: 5, y: 10)
            }
            
            // Stem
            RoundedRectangle(cornerRadius: 4)
                .fill(Color.green.opacity(0.8))
                .frame(width: 8, height: 30)
            
            // Pot
            Circle()
                .fill(Color.brown.opacity(0.6))
                .frame(width: 60, height: 60)
        }
    }
}

struct BlobAvatar: View {
    let isBlinking: Bool
    
    var body: some View {
        ZStack {
            // Body
            Circle()
                .fill(
                    LinearGradient(
                        colors: [Theme.primary, Theme.secondary],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 120, height: 120)
            
            // Eyes
            HStack(spacing: 24) {
                Eye(isBlinking: isBlinking)
                Eye(isBlinking: isBlinking)
            }
            .offset(y: -10)
            
            // Smile
            Arc(startAngle: .degrees(0), endAngle: .degrees(180), clockwise: false)
                .stroke(Color.white, lineWidth: 4)
                .frame(width: 40, height: 20)
                .offset(y: 20)
        }
    }
}

struct BearAvatar: View {
    let isBlinking: Bool
    
    var body: some View {
        ZStack {
            // Ears
            HStack(spacing: 80) {
                Circle()
                    .fill(Theme.accent)
                    .frame(width: 35, height: 35)
                    .offset(y: -40)
                
                Circle()
                    .fill(Theme.accent)
                    .frame(width: 35, height: 35)
                    .offset(y: -40)
            }
            
            // Head
            Circle()
                .fill(
                    LinearGradient(
                        colors: [Theme.accent, Theme.primary],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .frame(width: 100, height: 100)
            
            // Face
            VStack(spacing: 8) {
                // Eyes
                HStack(spacing: 20) {
                    Eye(isBlinking: isBlinking)
                    Eye(isBlinking: isBlinking)
                }
                
                // Nose
                Circle()
                    .fill(Color.black)
                    .frame(width: 12, height: 12)
                
                // Smile
                Arc(startAngle: .degrees(0), endAngle: .degrees(180), clockwise: false)
                    .stroke(Color.black, lineWidth: 3)
                    .frame(width: 30, height: 15)
            }
            .offset(y: -5)
        }
    }
}

struct EvolvedAvatar: View {
    let isBlinking: Bool
    
    var body: some View {
        ZStack {
            // Energy aura
            Circle()
                .stroke(
                    LinearGradient(
                        colors: [Theme.primary, Theme.secondary, Theme.accent],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 4
                )
                .frame(width: 140, height: 140)
            
            // Body
            Circle()
                .fill(
                    LinearGradient(
                        colors: [Theme.primary, Theme.accent],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 110, height: 110)
            
            // Face features
            VStack(spacing: 10) {
                // Eyes
                HStack(spacing: 22) {
                    Eye(isBlinking: isBlinking, color: .white)
                    Eye(isBlinking: isBlinking, color: .white)
                }
                
                // Big confident smile
                Arc(startAngle: .degrees(0), endAngle: .degrees(180), clockwise: false)
                    .stroke(Color.white, lineWidth: 5)
                    .frame(width: 45, height: 25)
            }
            .offset(y: -5)
            
            // Crown/antenna
            VStack(spacing: 0) {
                Circle()
                    .fill(Color.yellow)
                    .frame(width: 15, height: 15)
                
                Rectangle()
                    .fill(Color.yellow.opacity(0.7))
                    .frame(width: 3, height: 20)
            }
            .offset(y: -70)
        }
    }
}

struct Eye: View {
    let isBlinking: Bool
    var color: Color = .black
    
    var body: some View {
        Group {
            if isBlinking {
                Capsule()
                    .fill(color)
                    .frame(width: 12, height: 2)
            } else {
                Circle()
                    .fill(color)
                    .frame(width: 12, height: 12)
            }
        }
    }
}

struct Arc: Shape {
    var startAngle: Angle
    var endAngle: Angle
    var clockwise: Bool
    
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.addArc(
            center: CGPoint(x: rect.midX, y: rect.midY),
            radius: rect.width / 2,
            startAngle: startAngle,
            endAngle: endAngle,
            clockwise: clockwise
        )
        return path
    }
}
