// MARK: - TaskCardView.swift

import SwiftUI

struct TaskCardView: View {
    let task: Task
    let onComplete: () -> Void
    @State private var isPressed = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(taskIcon)
                    .font(.title2)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(task.type.rawValue)
                        .font(.caption)
                        .foregroundColor(.gray)
                    
                    Text(task.title)
                        .font(.headline)
                        .foregroundColor(.black)
                }
                
                Spacer()
                
                if task.isCompleted {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.green)
                        .font(.title2)
                } else {
                    Text("+\(task.xpReward) XP")
                        .font(.caption)
                        .fontWeight(.bold)
                        .foregroundColor(Theme.primary)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Theme.primary.opacity(0.2))
                        .cornerRadius(8)
                }
            }
            
            Text(task.description)
                .font(.subheadline)
                .foregroundColor(.gray)
                .lineLimit(3)
            
            if !task.isCompleted {
                Button(action: {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                        isPressed = true
                    }
                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                        withAnimation {
                            isPressed = false
                        }
                        onComplete()
                    }
                }) {
                    HStack {
                        Spacer()
                        Text("Complete Task")
                            .font(.headline)
                            .foregroundColor(.white)
                        Spacer()
                    }
                    .padding()
                    .background(
                        LinearGradient(
                            colors: [Theme.primary, Theme.secondary],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(12)
                }
                .scaleEffect(isPressed ? 0.95 : 1.0)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(Theme.cardCornerRadius)
        .shadow(color: Theme.shadowColor, radius: Theme.shadowRadius, x: 0, y: 4)
    }
    
    private var taskIcon: String {
        switch task.type {
        case .gesture: return "🤸"
        case .speaking: return "🎤"
        case .mindset: return "🧠"
        case .emotion: return "😊"
        case .social: return "👥"
        case .confidence: return "💪"
        }
    }
}
