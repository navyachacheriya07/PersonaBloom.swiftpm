// MARK: - ProgressViewModel.swift

import SwiftUI

class ProgressViewModel: ObservableObject {
    @AppStorage("userXP") var xp: Int = 0
    @AppStorage("userLevel") var level: Int = 1
    @AppStorage("userStreak") var streak: Int = 0
    @AppStorage("dailyTasksCompleted") var dailyTasksCompleted: Int = 0
    
    @Published var currentSession: DailySession?
    
    var avatarStage: Int {
        if level <= 1 { return 0 }
        else if level <= 3 { return 2 }
        else if level <= 5 { return 4 }
        else { return 6 }
    }
    
    var dailyProgress: Double {
        guard let session = currentSession else { return 0 }
        return Double(session.completedTasks) / Double(session.tasks.count)
    }
    
    init() {
        loadDailySession()
    }
    
    func loadDailySession() {
        currentSession = DataManager.shared.loadDailySession()
    }
    
    func completeTask(taskId: UUID) {
        guard var session = currentSession else { return }
        
        if let index = session.tasks.firstIndex(where: { $0.id == taskId }) {
            session.tasks[index].isCompleted = true
            let xpEarned = session.tasks[index].xpReward
            
            addXP(xpEarned)
            currentSession = session
            dailyTasksCompleted += 1
            
            // Haptic feedback
            let generator = UINotificationFeedbackGenerator()
            generator.notificationOccurred(.success)
        }
    }
    
    func addXP(_ amount: Int) {
        xp += amount
        checkLevelUp()
    }
    
    private func checkLevelUp() {
        let xpNeeded = level * 300
        
        if xp >= xpNeeded {
            level += 1
            xp = xp - xpNeeded
            
            // Haptic for level up
            let generator = UINotificationFeedbackGenerator()
            generator.notificationOccurred(.success)
        }
    }
    
    func incrementStreak() {
        streak += 1
    }
    
    func resetProgress() {
        xp = 0
        level = 1
        streak = 0
        dailyTasksCompleted = 0
    }
}
