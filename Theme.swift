// MARK: - Theme.swift

import SwiftUI

struct Theme {
    static let primary = Color(hex: "A78BFA")      // soft lavender
    static let secondary = Color(hex: "93C5FD")    // pastel blue
    static let accent = Color(hex: "F9A8D4")       // soft pink
    static let background = Color(hex: "FFF7ED")   // warm cream
    static let cardBackground = Color.white
    
    static let shadowColor = Color.black.opacity(0.05)
    static let textPrimary = Color.black
    static let textSecondary = Color.gray
    
    static let cornerRadius: CGFloat = 16
    static let cardCornerRadius: CGFloat = 20
    static let shadowRadius: CGFloat = 8
}
