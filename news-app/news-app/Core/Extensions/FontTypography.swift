//
//  Font+Typography.swift
//  news-app
//
//  Created by Eyüp Furkan Tüylü on 7.08.2025.
//

import SwiftUI

// MARK: - Typography System following DESIGN_SYSTEM.md
extension Font {
    // Headlines
    static let headlineXLarge = Font.system(.largeTitle, weight: .bold)    // 34pt
    static let headlineLarge = Font.system(.title, weight: .bold)          // 28pt
    static let headlineMedium = Font.system(.title2, weight: .semibold)    // 22pt
    static let headlineSmall = Font.system(.title3, weight: .semibold)     // 20pt
    
    // Body Text
    static let bodyLarge = Font.system(.body, weight: .regular)            // 17pt
    static let bodyMedium = Font.system(.callout, weight: .regular)        // 16pt
    static let bodySmall = Font.system(.subheadline, weight: .regular)     // 15pt
    
    // Supporting Text
    static let caption = Font.system(.caption, weight: .regular)           // 12pt
    static let footnote = Font.system(.footnote, weight: .regular)         // 13pt
    
    // Custom weights
    static let fontLight = Font.system(.body, design: .default, weight: .light)
    static let fontRegular = Font.system(.body, design: .default, weight: .regular)
    static let fontMedium = Font.system(.body, design: .default, weight: .medium)
    static let fontSemiBold = Font.system(.body, design: .default, weight: .semibold)
    static let fontBold = Font.system(.body, design: .default, weight: .bold)
    
    // Scaled fonts for accessibility
    static func scaledFont(size: CGFloat, weight: Font.Weight = .regular) -> Font {
        return .system(size: size, weight: weight, design: .default)
    }
}

// MARK: - Line Height Constants
struct LineHeight {
    static let tight: CGFloat = 1.2    // Headlines
    static let normal: CGFloat = 1.4   // Body text
    static let relaxed: CGFloat = 1.6  // Reading content
}
