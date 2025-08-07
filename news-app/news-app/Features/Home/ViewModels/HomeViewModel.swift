//
//  HomeViewModel.swift
//  news-app
//
//  Created by Eyüp Furkan Tüylü on 7.08.2025.
//

import Foundation
import SwiftUI

// MARK: - HomeViewModel following MVVM architecture patterns
@MainActor
final class HomeViewModel: ObservableObject {
    // MARK: - Published Properties
    @Published private(set) var articles: [Article] = []
    @Published private(set) var isLoading = false
    @Published private(set) var errorMessage: String?
    @Published var selectedCategory: Category?
    
    // MARK: - Computed Properties
    var filteredArticles: [Article] {
        guard let selectedCategory = selectedCategory else {
            return articles
        }
        
        return articles.filter { $0.category.id == selectedCategory.id }
    }
    
    var breakingNews: [Article] {
        return articles.filter { $0.isBreaking }
    }
    
    var featuredArticles: [Article] {
        return articles.filter { $0.isFeatured }
    }
    
    // MARK: - Dependencies (will be injected later)
    // private let networkManager: NetworkManagerProtocol
    // private let analyticsManager: AnalyticsManagerProtocol
    // private let cacheManager: CacheManagerProtocol
    
    // MARK: - Private Properties
    private var loadingTask: Task<Void, Never>?
    
    // MARK: - Initialization
    init() {
        // For now, load mock data
        loadMockData()
    }
    
    deinit {
        loadingTask?.cancel()
    }
    
    // MARK: - Public Methods
    
    /// Loads articles from the network or cache
    /// - Parameters:
    ///   - forceRefresh: If true, bypasses cache and fetches fresh data
    ///   - category: Optional category filter
    func loadArticles(forceRefresh: Bool = false, category: Category? = nil) {
        loadingTask?.cancel()
        
        loadingTask = Task {
            await performLoadArticles(forceRefresh: forceRefresh, category: category)
        }
    }
    
    /// Refreshes articles by forcing a network request
    func refreshArticles() {
        loadArticles(forceRefresh: true)
    }
    
    /// Selects a category for filtering
    /// - Parameter category: Category to filter by, nil for all articles
    func selectCategory(_ category: Category?) {
        selectedCategory = category
        
        // Analytics tracking (will be implemented later)
        if let category = category {
            print("📊 Category selected: \(category.name)")
        } else {
            print("📊 All categories selected")
        }
    }
    
    /// Handles article selection
    /// - Parameter article: Selected article
    func selectArticle(_ article: Article) {
        // Analytics tracking (will be implemented later)
        print("📊 Article selected: \(article.title)")
    }
    
    // MARK: - Private Methods
    
    private func performLoadArticles(forceRefresh: Bool, category: Category?) async {
        isLoading = true
        errorMessage = nil
        
        // Simulate network delay
        try? await Task.sleep(nanoseconds: 1_000_000_000) // 1 second
        
        do {
            // TODO: Replace with actual network call
            let mockArticles = generateMockArticles()
            
            guard !Task.isCancelled else { return }
            
            articles = mockArticles
            
            print("✅ Articles loaded: \(mockArticles.count)")
            
        } catch {
            guard !Task.isCancelled else { return }
            
            errorMessage = "Haberler yüklenirken bir hata oluştu: \(error.localizedDescription)"
            print("❌ Error loading articles: \(error)")
        }
        
        isLoading = false
    }
    
    private func loadMockData() {
        articles = generateMockArticles()
    }
    
    private func generateMockArticles() -> [Article] {
        let categories = [
            Category.mock(name: "Teknoloji", slug: "teknoloji"),
            Category.mock(name: "Spor", slug: "spor"),
            Category.mock(name: "Ekonomi", slug: "ekonomi"),
            Category.mock(name: "Dünya", slug: "dunya"),
            Category.mock(name: "Sağlık", slug: "saglik")
        ]
        
        let sampleTitles = [
            "Apple'ın Yeni iPhone 16 Serisi Tanıtıldı",
            "Türkiye Milli Takımı Avrupa Şampiyonu Oldu",
            "Bitcoin 100.000 Doları Aştı",
            "NASA Mars'ta Su Buldu",
            "Yeni Kanser Tedavisi Geliştirildi",
            "Tesla'nın Otonom Araçları Yollarda",
            "Galatasaray Şampiyonlar Ligi'nde Finale Çıktı",
            "Türk Lirası Güçlendi",
            "SpaceX Mars'a İlk İnsanlı Uçuşu Gerçekleştirdi",
            "COVID-19 Aşısında Yeni Gelişme"
        ]
        
        return (0..<20).map { index in
            let category = categories[index % categories.count]
            let title = sampleTitles[index % sampleTitles.count]
            let isBreaking = index < 2 // İlk 2 haber son dakika
            
            return Article.mock(
                title: title,
                summary: "\(title) hakkında detaylı bilgiler. Bu önemli gelişme hakkında daha fazla bilgi edinmek için haberi okuyun.",
                category: category,
                isBreaking: isBreaking
            )
        }
    }
}

// MARK: - Loading State Enum
enum LoadingState {
    case idle
    case loading
    case loaded([Article])
    case error(String)
}
