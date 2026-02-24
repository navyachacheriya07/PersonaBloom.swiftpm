// MARK: - DailySessionView.swift

import SwiftUI

struct DailySessionView: View {
    @EnvironmentObject var progress: ProgressViewModel
    @Environment(\.dismiss) var dismiss
    @State private var showCompletionAnimation = false
    
    var body: some View {
        ZStack {
            ScrollView {
                VStack(spacing: 20) {
                    // Session Header
                    VStack(spacing: 8) {
                        Text("Today's Growth Session")
                            .font(.title2)
                            .fontWeight(.bold)
                        
                        Text("Complete all 6 tasks to unlock tomorrow's journey")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.top)
                    
                    // Progress indicator
                    if let session = progress.currentSession {
                        VStack(spacing: 8) {
                            HStack {
                                Text("\(session.completedTasks) / \(session.tasks.count)")
                                    .font(.headline)
                                    .foregroundColor(Theme.primary)
                                
                                Spacer()
                                
                                Text("Progress")
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                            }
                            
                            GeometryReader { geometry in
                                ZStack(alignment: .leading) {
                                    RoundedRectangle(cornerRadius: 10)
                                        .fill(Color.gray.opacity(0.2))
                                    
                                    RoundedRectangle(cornerRadius: 10)
                                        .fill(
                                            LinearGradient(
                                                colors: [Theme.primary, Theme.accent],
                                                startPoint: .leading,
                                                endPoint: .trailing
                                            )
                                        )
                                        .frame(width: geometry.size.width * session.progress)
                                        .animation(.spring(), value: session.progress)
                                }
                            }
                            .frame(height: 12)
                        }
                        .padding(.horizontal)
                        
                        // Task list
                        ForEach(session.tasks) { task in
                            TaskCardView(task: task) {
                                completeTask(task)
                            }
                            .padding(.horizontal)
                        }
                    }
                    
                    Spacer(minLength: 40)
                }
            }
            .background(Theme.background)
            .navigationBarTitleDisplayMode(.inline)
            
            // Completion overlay
            if showCompletionAnimation {
                CompletionOverlay()
                    .transition(.scale.combined(with: .opacity))
            }
        }
    }
    
    private func completeTask(_ task: Task) {
        progress.completeTask(taskId: task.id)
        
        // Check if all tasks completed
        if let session = progress.currentSession, session.completedTasks == session.tasks.count {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                withAnimation(.spring()) {
                    showCompletionAnimation = true
                }
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
                    withAnimation {
                        showCompletionAnimation = false
                    }
                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                        dismiss()
                    }
                }
            }
        }
    }
}

struct CompletionOverlay: View {
    @State private var scale: CGFloat = 0.5
    @State private var opacity: Double = 0
    
    var body: some View {
        ZStack {
            Color.black.opacity(0.4)
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                Text("🌸")
                    .font(.system(size: 80))
                    .scaleEffect(scale)
                
                Text("You did amazing today!")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                Text("Small steps = big growth 💛")
                    .font(.headline)
                    .foregroundColor(.white.opacity(0.9))
            }
            .padding(40)
            .background(
                LinearGradient(
                    colors: [Theme.primary, Theme.accent],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .cornerRadius(24)
            .shadow(radius: 20)
            .opacity(opacity)
        }
        .onAppear {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.6)) {
                scale = 1.0
                opacity = 1.0
            }
        }
    }
}
