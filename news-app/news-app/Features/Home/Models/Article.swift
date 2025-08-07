//
//  Article.swift
//  news-app
//
//  Created by Eyüp Furkan Tüylü on 7.08.2025.
//

import Foundation

// MARK: - Article Model following API_SPECIFICATION.md
struct Article: Codable, Identifiable {
    let id: String
    let title: String
    let summary: String
    let content: String
    let imageUrl: String?
    let thumbnailUrl: String?
    let author: Author
    let category: Category
    let tags: [String]
    let publishedAt: String
    let updatedAt: String
    let viewCount: Int
    let shareCount: Int
    let commentCount: Int
    let readTime: Int
    let isBreaking: Bool
    let isFeatured: Bool
    let status: String
    
    // Computed properties
    var publishedDate: Date {
        let formatter = ISO8601DateFormatter()
        return formatter.date(from: publishedAt) ?? Date()
    }
    
    var imageURL: URL? {
        guard let imageUrl = imageUrl else { return nil }
        return URL(string: imageUrl)
    }
    
    var thumbnailURL: URL? {
        guard let thumbnailUrl = thumbnailUrl else { return nil }
        return URL(string: thumbnailUrl)
    }
}

// MARK: - Author Model
struct Author: Codable {
    let id: String
    let name: String
    let avatar: String?
}

// MARK: - Category Model
struct Category: Codable, Identifiable {
    let id: String
    let name: String
    let slug: String
    let description: String?
    let color: String?
    let icon: String?
    let imageUrl: String?
    let articleCount: Int?
    let isActive: Bool?
    let sortOrder: Int?
}

// MARK: - API Response Models
struct APIResponse<T: Codable>: Codable {
    let success: Bool
    let data: T?
    let message: String?
    let timestamp: String
    
    // For error responses
    let error: APIError?
}

struct APIError: Codable {
    let code: String
    let message: String
    let details: [String: String]?
}

struct PaginatedResponse<T: Codable>: Codable {
    let success: Bool
    let data: [T]
    let pagination: PaginationInfo
    let message: String?
    let timestamp: String
}

struct PaginationInfo: Codable {
    let page: Int
    let pageSize: Int
    let totalPages: Int
    let totalItems: Int
    let hasNext: Bool
    let hasPrevious: Bool
}

// MARK: - Mock Data Extensions for Testing
#if DEBUG
extension Article {
    static func mock(
        id: String = UUID().uuidString,
        title: String = "Teknoloji Dünyasından Son Gelişmeler",
        summary: String = "Yapay zeka, mobil teknolojiler ve yazılım geliştirme alanındaki en güncel haberler ve trendler.",
        content: String = """
Teknoloji dünyası her geçen gün yeni gelişmelerle karşımıza çıkıyor. Özellikle yapay zeka alanındaki ilerlemeler, mobil uygulama geliştirme teknolojileri ve yazılım mühendisliği pratikleri büyük değişimler yaşıyor.

## Yapay Zeka Devrimi

2024 yılında yapay zeka teknolojileri hayatımızın her alanına entegre olmaya devam ediyor. Machine learning algoritmaları artık daha hızlı ve verimli çalışıyor.

## Mobile Development Trendleri

• SwiftUI ve Compose ile native geliştirme
• Cross-platform çözümler: Flutter ve React Native
• Performans optimizasyonları
• Modern UI/UX tasarım prensipleri

## Yazılım Geliştirme Best Practices

Günümüzde yazılım geliştirme süreçlerinde dikkat edilmesi gereken önemli noktalar:

1. **Clean Architecture**: Sürdürülebilir kod mimarisi
2. **Test-Driven Development**: Güvenilir yazılım geliştirme
3. **DevOps Practices**: Sürekli entegrasyon ve dağıtım
4. **Code Review**: Kaliteli kod standartları

Bu gelişmeler teknoloji sektöründe çalışan herkes için büyük fırsatlar sunuyor.
""",
        imageUrl: String? = "https://picsum.photos/800/450",
        author: Author = Author.mock(),
        category: Category = Category.mock(),
        publishedAt: String = "2024-08-07T12:00:00Z",
        isBreaking: Bool = false
    ) -> Article {
        return Article(
            id: id,
            title: title,
            summary: summary,
            content: content,
            imageUrl: imageUrl,
            thumbnailUrl: imageUrl,
            author: author,
            category: category,
            tags: ["teknoloji", "yazılım", "mobil", "ai"],
            publishedAt: publishedAt,
            updatedAt: publishedAt,
            viewCount: Int.random(in: 1000...8500),
            shareCount: Int.random(in: 25...150),
            commentCount: Int.random(in: 5...80),
            readTime: Int.random(in: 3...8),
            isBreaking: isBreaking,
            isFeatured: Bool.random(),
            status: "published"
        )
    }
}

extension Author {
    static func mock(
        id: String = UUID().uuidString,
        name: String = "Ahmet Yazıcı",
        avatar: String? = "https://picsum.photos/100/100"
    ) -> Author {
        return Author(id: id, name: name, avatar: avatar)
    }
}

extension Category {
    static func mock(
        id: String = UUID().uuidString,
        name: String = "Teknoloji",
        slug: String = "teknoloji"
    ) -> Category {
        return Category(
            id: id,
            name: name,
            slug: slug,
            description: "Teknoloji haberleri",
            color: "#000000",
            icon: "tech",
            imageUrl: "https://picsum.photos/200/200",
            articleCount: Int.random(in: 10...100),
            isActive: true,
            sortOrder: 1
        )
    }
}

extension PaginationInfo {
    static func mock(
        page: Int = 1,
        pageSize: Int = 20,
        totalPages: Int = 5,
        totalItems: Int = 100
    ) -> PaginationInfo {
        return PaginationInfo(
            page: page,
            pageSize: pageSize,
            totalPages: totalPages,
            totalItems: totalItems,
            hasNext: page < totalPages,
            hasPrevious: page > 1
        )
    }
}
#endif
