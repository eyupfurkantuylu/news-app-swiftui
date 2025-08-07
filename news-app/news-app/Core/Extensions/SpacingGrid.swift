//
//  Spacing+Grid.swift
//  news-app
//
//  Created by Eyüp Furkan Tüylü on 7.08.2025.
//

import SwiftUI

// MARK: - 8-Point Grid Spacing System following DESIGN_SYSTEM.md
struct Spacing {
    // 8-point grid system
    static let baseUnit: CGFloat = 8
    
    // Spacing values
    static let spacing2 = baseUnit * 0.25  // 2pt
    static let spacing4 = baseUnit * 0.5   // 4pt
    static let spacing8 = baseUnit         // 8pt
    static let spacing12 = baseUnit * 1.5  // 12pt
    static let spacing16 = baseUnit * 2    // 16pt
    static let spacing24 = baseUnit * 3    // 24pt
    static let spacing32 = baseUnit * 4    // 32pt
    static let spacing48 = baseUnit * 6    // 48pt
    static let spacing64 = baseUnit * 8    // 64pt
    
    // Component-specific spacing
    static let cardPadding = spacing16
    static let cardSpacing = spacing12
    static let listItemPadding = spacing16
    static let listItemSpacing = spacing8
    static let screenPadding = spacing16
    static let sectionSpacing = spacing32
}

// MARK: - View Extensions for Spacing
extension View {
    func spacing(_ value: CGFloat) -> some View {
        self.padding(value)
    }
    
    func cardStyle() -> some View {
        self
            .padding(Spacing.cardPadding)
            .background(Color.backgroundPrimary)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
    }
}
