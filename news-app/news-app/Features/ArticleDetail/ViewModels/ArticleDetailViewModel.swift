//
//  ArticleDetailViewModel.swift
//  news-app
//
//  Created by Eyüp Furkan Tüylü on 7.08.2025.
//

import Foundation
import SwiftUI

// MARK: - ArticleDetailViewModel following MVVM architecture
@MainActor
class ArticleDetailViewModel: ObservableObject {
    @Published var article: Article
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var isFavorite = false
    @Published var isSharing = false
    
    // Reading progress tracking
    @Published var readProgress: Double = 0.0
    @Published var isReading = false
    
    init(article: Article) {
        self.article = article
        checkIfFavorite()
    }
    
    // MARK: - Article Actions
    func toggleFavorite() {
        // TODO: Implement local storage for favorites
        isFavorite.toggle()
        
        // Analytics tracking
        // AnalyticsManager.shared.track(
        //     event: isFavorite ? .addToFavorites : .removeFromFavorites,
        //     properties: ["article_id": article.id]
        // )
    }
    
    func shareArticle() {
        isSharing = true
        
        // Analytics tracking
        // AnalyticsManager.shared.track(
        //     event: .shareArticle,
        //     properties: ["article_id": article.id, "share_method": "native"]
        // )
    }
    
    func trackReadProgress(_ progress: Double) {
        readProgress = progress
        
        // Track reading milestones
        if progress >= 0.5 && !isReading {
            isReading = true
            // AnalyticsManager.shared.track(
            //     event: .articleReadStarted,
            //     properties: ["article_id": article.id]
            // )
        }
        
        if progress >= 0.9 {
            // AnalyticsManager.shared.track(
            //     event: .articleReadCompleted,
            //     properties: ["article_id": article.id, "read_time": article.readTime]
            // )
        }
    }
    
    // MARK: - Private Methods
    private func checkIfFavorite() {
        // TODO: Check if article is in favorites from local storage
        isFavorite = false
    }
}
