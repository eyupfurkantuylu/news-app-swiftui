//
//  ArticleCard.swift
//  news-app
//
//  Created by Eyüp Furkan Tüylü on 7.08.2025.
//

import SwiftUI

// MARK: - Article Card Component following DESIGN_SYSTEM.md
struct ArticleCard: View {
    let article: Article
    let onTap: (Article) -> Void
    
    var body: some View {
        ArticleCardContent(article: article)
            .contentShape(Rectangle()) // Tüm kart alanını tıklanabilir yapar
            .onTapGesture {
                onTap(article)
            }
            .accessibilityElement(children: .combine)
            .accessibilityLabel("Haber: \(article.title)")
            .accessibilityHint("Haber detayını görüntülemek için çift dokunun")
            .accessibilityAddTraits(.isButton)
    }
}

// MARK: - Article Card Content (without gesture handling)
struct ArticleCardContent: View {
    let article: Article
    
    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.spacing12) {
            // Image
            ArticleImage(url: article.imageURL)
            
            VStack(alignment: .leading, spacing: Spacing.spacing8) {
                // Breaking News Badge
                if article.isBreaking {
                    BreakingNewsBadge()
                }
                
                // Category - Black & White theme
                CategoryTag(category: article.category)
                
                // Title
                Text(article.title)
                    .font(.headlineSmall)
                    .foregroundColor(.textPrimary)
                    .lineLimit(3)
                    .multilineTextAlignment(.leading)
                
                // Summary
                Text(article.summary)
                    .font(.bodySmall)
                    .foregroundColor(.textSecondary)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                
                // Meta info
                ArticleMeta(article: article)
            }
            .padding(.horizontal, Spacing.spacing16)
            .padding(.bottom, Spacing.spacing16)
        }
        .cardStyle()
    }
}

// MARK: - Breaking News Badge
struct BreakingNewsBadge: View {
    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: "exclamationmark.triangle.fill")
                .font(.caption2)
            
            Text("SON DAKİKA")
                .font(.caption2)
                .fontWeight(.bold)
        }
        .foregroundColor(.white)
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .background(Color.statusRed)
        .clipShape(RoundedRectangle(cornerRadius: 4))
    }
}

// MARK: - Category Tag with Black & White Theme
struct CategoryTag: View {
    let category: Category
    
    var body: some View {
        Text(category.name.uppercased())
            .font(.caption2)
            .foregroundColor(.categoryText)
            .fontWeight(.medium)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(Color.categoryBackground)
            .clipShape(RoundedRectangle(cornerRadius: 4))
    }
}

// MARK: - Article Metadata
struct ArticleMeta: View {
    let article: Article
    
    var body: some View {
        HStack(spacing: Spacing.spacing12) {
            // Author
            HStack(spacing: 4) {
                Image(systemName: "person.circle.fill")
                    .font(.caption)
                    .foregroundColor(.textTertiary)
                
                Text(article.author.name)
                    .font(.caption)
                    .foregroundColor(.textTertiary)
            }
            
            // Separator
            Circle()
                .fill(Color.textTertiary)
                .frame(width: 3, height: 3)
            
            // Read time
            HStack(spacing: 4) {
                Image(systemName: "clock")
                    .font(.caption)
                    .foregroundColor(.textTertiary)
                
                Text("\(article.readTime) dk")
                    .font(.caption)
                    .foregroundColor(.textTertiary)
            }
            
            Spacer()
            
            // Published time
            Text(article.publishedDate.timeAgo)
                .font(.caption)
                .foregroundColor(.textTertiary)
        }
    }
}

// MARK: - Article Image with Loading and Error States
struct ArticleImage: View {
    let url: URL?
    
    var body: some View {
        AsyncImage(url: url) { phase in
            switch phase {
            case .success(let image):
                image
                    .resizable()
                    .aspectRatio(16/9, contentMode: .fill)
            case .failure(_):
                Rectangle()
                    .fill(Color.gray.opacity(0.3))
                    .aspectRatio(16/9, contentMode: .fill)
                    .overlay {
                        VStack(spacing: 8) {
                            Image(systemName: "photo")
                                .font(.title2)
                                .foregroundColor(.gray)
                            
                            Text("Görsel yüklenemedi")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                    }
            case .empty:
                Rectangle()
                    .fill(Color.gray.opacity(0.3))
                    .aspectRatio(16/9, contentMode: .fill)
                    .overlay {
                        VStack(spacing: 8) {
                            ProgressView()
                                .progressViewStyle(CircularProgressViewStyle(tint: .gray))
                            
                            Text("Yükleniyor...")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                    }
            @unknown default:
                EmptyView()
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}

// MARK: - Date Extension for Time Ago
extension Date {
    var timeAgo: String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .short
        formatter.locale = Locale(identifier: "tr_TR")
        return formatter.localizedString(for: self, relativeTo: Date())
    }
}

// MARK: - Preview
#Preview {
    VStack(spacing: 16) {
        ArticleCard(article: Article.mock(isBreaking: true)) { _ in }
        ArticleCard(article: Article.mock(isBreaking: false)) { _ in }
    }
    .padding()
    .background(Color.backgroundSecondary)
}
