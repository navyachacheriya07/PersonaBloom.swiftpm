// MARK: - GrowthView.swift

import SwiftUI

struct GrowthView: View {
    @EnvironmentObject var progress: ProgressViewModel
    
    private var metrics = DataManager.shared.getGrowthMetrics()
    
    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                // Stats overview
                VStack(spacing: 16) {
                    Text("Your Growth Journey")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    HStack(spacing: 16) {
                        GrowthStatCard(
                            title: "Days Active",
                            value: "\(progress.streak)",
                            icon: "🔥",
                            color: Theme.accent
                        )
                        
                        GrowthStatCard(
                            title: "Tasks Done",
                            value: "\(progress.dailyTasksCompleted)",
                            icon: "✅",
                            color: Theme.primary
                        )
                    }
                }
                .padding(.horizontal)
                .padding(.top)
                
                // Metrics
                VStack(alignment: .leading, spacing: 20) {
                    Text("📊 Key Metrics")
                        .font(.title3)
                        .fontWeight(.semibold)
                        .padding(.horizontal)
                    
                    ForEach(metrics) { metric in
                        MetricCard(metric: metric)
                            .padding(.horizontal)
                    }
                }
                
                // Weekly progress
                VStack(alignment: .leading, spacing: 16) {
                    Text("📅 Last 7 Days")
                        .font(.title3)
                        .fontWeight(.semibold)
                        .padding(.horizontal)
                    
                    WeeklyProgressChart(streak: progress.streak)
                        .frame(height: 200)
                        .padding(.horizontal)
                }
                
                // Motivational message
                VStack(spacing: 8) {
                    Text("💛")
                        .font(.system(size: 40))
                    
                    Text("You're making amazing progress!")
                        .font(.headline)
                        .multilineTextAlignment(.center)
                    
                    Text("Every small step counts. Keep going!")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                }
                .padding()
                .background(Color.white)
                .cornerRadius(Theme.cardCornerRadius)
                .shadow(color: Theme.shadowColor, radius: Theme.shadowRadius, x: 0, y: 4)
                .padding(.horizontal)
                
                Spacer(minLength: 20)
            }
            .padding(.vertical)
        }
        .background(Theme.background)
        .navigationTitle("My Growth")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct GrowthStatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 8) {
            Text(icon)
                .font(.title)
            
            Text(value)
                .font(.title)
                .fontWeight(.bold)
                .foregroundColor(color)
            
            Text(title)
                .font(.caption)
                .foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.white)
        .cornerRadius(Theme.cornerRadius)
        .shadow(color: Theme.shadowColor, radius: Theme.shadowRadius, x: 0, y: 4)
    }
}

struct MetricCard: View {
    let metric: GrowthMetric
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(metric.icon)
                    .font(.title2)
                
                Text(metric.name)
                    .font(.headline)
                
                Spacer()
                
                Text("\(Int(metric.value * 100))%")
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundColor(metric.color)
            }
            
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.gray.opacity(0.2))
                    
                    RoundedRectangle(cornerRadius: 8)
                        .fill(
                            LinearGradient(
                                colors: [metric.color, metric.color.opacity(0.7)],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(width: geometry.size.width * metric.value)
                }
            }
            .frame(height: 12)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(Theme.cardCornerRadius)
        .shadow(color: Theme.shadowColor, radius: Theme.shadowRadius, x: 0, y: 4)
    }
}

struct WeeklyProgressChart: View {
    let streak: Int
    
    private var weekData: [Int] {
        let days = min(streak, 7)
        return (0..<7).map { index in
            index < days ? Int.random(in: 3...6) : 0
        }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .bottom, spacing: 8) {
                ForEach(Array(weekData.enumerated()), id: \.offset) { index, value in
                    VStack(spacing: 4) {
                        ZStack(alignment: .bottom) {
                            RoundedRectangle(cornerRadius: 6)
                                .fill(Color.gray.opacity(0.2))
                                .frame(height: 120)
                            
                            if value > 0 {
                                RoundedRectangle(cornerRadius: 6)
                                    .fill(
                                        LinearGradient(
                                            colors: [Theme.primary, Theme.accent],
                                            startPoint: .bottom,
                                            endPoint: .top
                                        )
                                    )
                                    .frame(height: CGFloat(value) * 20)
                            }
                        }
                        
                        Text(dayLabel(for: index))
                            .font(.caption2)
                            .foregroundColor(.gray)
                    }
                    .frame(maxWidth: .infinity)
                }
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(Theme.cardCornerRadius)
        .shadow(color: Theme.shadowColor, radius: Theme.shadowRadius, x: 0, y: 4)
    }
    
    private func dayLabel(for index: Int) -> String {
        let days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]
        return days[index]
    }
}
