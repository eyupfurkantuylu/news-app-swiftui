//
//  Color+Theme.swift
//  news-app
//
//  Created by Eyüp Furkan Tüylü on 7.08.2025.
//

import SwiftUI

// MARK: - Black & White Theme Colors following DESIGN_SYSTEM.md
extension Color {
    // Primary Colors - Monochrome Design
    static let primaryBlack = Color(hex: "#000000")     // Primary actions
    static let primaryWhite = Color(hex: "#FFFFFF")     // Background
    static let accentGray = Color(hex: "#6B7280")       // Secondary actions
    
    // Status Colors (minimal color usage)
    static let statusRed = Color(hex: "#DC2626")        // Breaking News only
    static let statusGreen = Color(hex: "#059669")      // Success states only
    
    // Light Mode - Black & White Theme
    static let textPrimary = Color(hex: "#000000")      // Ana başlıklar
    static let textSecondary = Color(hex: "#374151")    // İçerik metni
    static let textTertiary = Color(hex: "#6B7280")     // Yardımcı bilgiler
    static let backgroundPrimary = Color(hex: "#FFFFFF")
    static let backgroundSecondary = Color(hex: "#F9FAFB")
    
    // Dark Mode - Inverted Black & White
    static let textPrimaryDark = Color(hex: "#FFFFFF")
    static let textSecondaryDark = Color(hex: "#D1D5DB")
    static let textTertiaryDark = Color(hex: "#9CA3AF")
    static let backgroundPrimaryDark = Color(hex: "#000000")
    static let backgroundSecondaryDark = Color(hex: "#111827")
    
    // Category Colors - No colored categories
    static let categoryIndicator = Color(hex: "#000000")     // Black border/underline
    static let categoryBackground = Color(hex: "#F3F4F6")    // Light gray background
    static let categoryText = Color(hex: "#000000")          // Black text
    
    // Dark mode variants
    static let categoryIndicatorDark = Color(hex: "#FFFFFF")
    static let categoryBackgroundDark = Color(hex: "#1F2937")
    static let categoryTextDark = Color(hex: "#FFFFFF")
    
    // Semantic Colors - Minimal usage
    static let success = Color(hex: "#000000")          // Black for success
    static let warning = Color(hex: "#6B7280")          // Gray for warnings
    static let error = Color(hex: "#DC2626")            // Red for errors only
    static let info = Color(hex: "#374151")             // Dark gray for info
    
    // Adaptive colors for light/dark mode
    static let adaptiveBackground = Color(UIColor.systemBackground)
    static let adaptiveText = Color(UIColor.label)
    static let adaptiveSecondaryText = Color(UIColor.secondaryLabel)
}

// MARK: - Color Hex Support
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }
        
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
