//
//  AppConstants.swift
//  news-app
//
//  Created by Eyüp Furkan Tüylü on 7.08.2025.
//

import Foundation

struct AppConstants {
    
    // MARK: - API Configuration
    struct API {
        #if DEBUG
        static let baseURL = "https://dev-api.newsapp.com/v1"
        #elseif STAGING
        static let baseURL = "https://staging-api.newsapp.com/v1"
        #else
        static let baseURL = "https://api.newsapp.com/v1"
        #endif
        
        static let defaultPageSize = 20
        static let maxPageSize = 100
        static let requestTimeout: TimeInterval = 30
    }
    
    // MARK: - Cache Configuration
    struct Cache {
        static let articlesExpiration: TimeInterval = 300 // 5 minutes
        static let categoriesExpiration: TimeInterval = 3600 // 1 hour
        static let trendingExpiration: TimeInterval = 600 // 10 minutes
        static let maxMemoryLimit = 50 * 1024 * 1024 // 50MB
    }
    
    // MARK: - UI Configuration
    struct UI {
        static let defaultAnimationDuration: Double = 0.3
        static let fastAnimationDuration: Double = 0.2
        static let slowAnimationDuration: Double = 0.5
        static let minimumTouchTarget: CGFloat = 44
    }
    
    // MARK: - User Defaults Keys
    struct UserDefaultsKeys {
        static let onboardingCompleted = "onboarding_completed"
        static let preferredLanguage = "preferred_language"
        static let notificationsEnabled = "notifications_enabled"
        static let darkModeEnabled = "dark_mode_enabled"
        static let favoriteCategories = "favorite_categories"
        static let totalArticlesRead = "total_articles_read"
    }
    
    // MARK: - Notification Names
    struct NotificationNames {
        static let openArticle = "openArticle"
        static let categorySelected = "categorySelected"
        static let userPreferencesChanged = "userPreferencesChanged"
    }
}