// MARK: - PersonaBloomApp.swift

import SwiftUI

@main
struct PersonaBloomApp: App {
    @StateObject private var progressViewModel = ProgressViewModel()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(progressViewModel)
        }
    }
}
