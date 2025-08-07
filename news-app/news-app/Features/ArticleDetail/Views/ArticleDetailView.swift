//
//  ArticleDetailView.swift
//  news-app
//
//  Created by Eyüp Furkan Tüylü on 7.08.2025.
//

import SwiftUI

// MARK: - ArticleDetailView following SwiftUI best practices
struct ArticleDetailView: View {
    @StateObject private var viewModel: ArticleDetailViewModel
    @Environment(\.dismiss) private var dismiss
    
    init(article: Article) {
        self._viewModel = StateObject(wrappedValue: ArticleDetailViewModel(article: article))
    }
    
    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: Spacing.spacing16) {
                // Hero Image
                if let imageURL = viewModel.article.imageURL {
                    AsyncImage(url: imageURL) { image in
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                    } placeholder: {
                        Rectangle()
                            .fill(Color.backgroundSecondary)
                            .overlay(
                                ProgressView()
                            )
                    }
                    .frame(height: 250)
                    .clipped()
                }
                
                VStack(alignment: .leading, spacing: Spacing.spacing16) {
                    // Category Badge
                    CategoryBadge(category: viewModel.article.category)
                    
                    // Title
                    Text(viewModel.article.title)
                        .font(.headlineLarge)
                        .foregroundColor(.textPrimary)
                        .lineLimit(nil)
                    
                    // Breaking News Indicator
                    if viewModel.article.isBreaking {
                        BreakingNewsIndicator()
                    }
                    
                    // Article Meta Information
                    ArticleMetaView(article: viewModel.article)
                    
                    // Summary
                    Text(viewModel.article.summary)
                        .font(.bodyLarge)
                        .foregroundColor(.textSecondary)
                        .lineSpacing(LineHeight.relaxed)
                        .padding(.vertical, Spacing.spacing8)
                    
                    Divider()
                        .background(Color.backgroundSecondary)
                    
                    // Content
                    Text(viewModel.article.content)
                        .font(.bodyMedium)
                        .foregroundColor(.textSecondary)
                        .lineSpacing(LineHeight.relaxed)
                        .onAppear {
                            viewModel.trackReadProgress(0.1)
                        }
                        .onDisappear {
                            viewModel.trackReadProgress(1.0)
                        }
                    
                    // Article Actions
                    ArticleActionsView(viewModel: viewModel)
                        .padding(.top, Spacing.spacing24)
                    
                    // Author Information
                    AuthorCardView(author: viewModel.article.author)
                        .padding(.top, Spacing.spacing16)
                }
                .padding(.horizontal, Spacing.screenPadding)
                .padding(.bottom, Spacing.spacing32)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                HStack(spacing: Spacing.spacing8) {
                    // Favorite Button
                    Button(action: viewModel.toggleFavorite) {
                        Image(systemName: viewModel.isFavorite ? "heart.fill" : "heart")
                            .foregroundColor(viewModel.isFavorite ? .statusRed : .textSecondary)
                    }
                    
                    // Share Button
                    Button(action: viewModel.shareArticle) {
                        Image(systemName: "square.and.arrow.up")
                            .foregroundColor(.textSecondary)
                    }
                }
            }
        }
        .sheet(isPresented: $viewModel.isSharing) {
            ShareSheet(items: [shareableContent])
        }
    }
    
    // MARK: - Computed Properties
    private var shareableContent: String {
        return "\(viewModel.article.title)\n\n\(viewModel.article.summary)"
    }
}

// MARK: - Supporting Views
struct CategoryBadge: View {
    let category: Category
    
    var body: some View {
        Text(category.name.uppercased())
            .font(.caption)
            .fontWeight(.semibold)
            .foregroundColor(.categoryText)
            .padding(.horizontal, Spacing.spacing8)
            .padding(.vertical, Spacing.spacing4)
            .background(Color.categoryBackground)
            .clipShape(RoundedRectangle(cornerRadius: 4))
    }
}

struct BreakingNewsIndicator: View {
    var body: some View {
        HStack(spacing: Spacing.spacing4) {
            Circle()
                .fill(Color.statusRed)
                .frame(width: 8, height: 8)
            
            Text("SON DAKİKA")
                .font(.caption)
                .fontWeight(.bold)
                .foregroundColor(.statusRed)
        }
    }
}

struct ArticleMetaView: View {
    let article: Article
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(article.author.name)
                    .font(.bodySmall)
                    .fontWeight(.medium)
                    .foregroundColor(.textPrimary)
                
                Text(formatDate(article.publishedDate))
                    .font(.caption)
                    .foregroundColor(.textTertiary)
            }
            
            Spacer()
            
            HStack(spacing: Spacing.spacing16) {
                MetaItem(icon: "eye", count: article.viewCount)
                MetaItem(icon: "heart", count: article.shareCount)
                
                Text("\(article.readTime) dk")
                    .font(.caption)
                    .foregroundColor(.textTertiary)
            }
        }
    }
    
    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        formatter.locale = Locale(identifier: "tr_TR")
        return formatter.string(from: date)
    }
}

struct MetaItem: View {
    let icon: String
    let count: Int
    
    var body: some View {
        HStack(spacing: 2) {
            Image(systemName: icon)
                .font(.caption)
                .foregroundColor(.textTertiary)
            
            Text(formatCount(count))
                .font(.caption)
                .foregroundColor(.textTertiary)
        }
    }
    
    private func formatCount(_ count: Int) -> String {
        if count >= 1000 {
            return String(format: "%.1fK", Double(count) / 1000.0)
        }
        return "\(count)"
    }
}

struct ArticleActionsView: View {
    @ObservedObject var viewModel: ArticleDetailViewModel
    
    var body: some View {
        HStack(spacing: Spacing.spacing24) {
            ActionButton(
                icon: viewModel.isFavorite ? "heart.fill" : "heart",
                text: "Favorile Ekle",
                isActive: viewModel.isFavorite,
                action: viewModel.toggleFavorite
            )
            
            ActionButton(
                icon: "square.and.arrow.up",
                text: "Paylaş",
                isActive: false,
                action: viewModel.shareArticle
            )
            
            Spacer()
        }
    }
}

struct ActionButton: View {
    let icon: String
    let text: String
    let isActive: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: Spacing.spacing8) {
                Image(systemName: icon)
                    .font(.bodySmall)
                    .foregroundColor(isActive ? .statusRed : .textSecondary)
                
                Text(text)
                    .font(.bodySmall)
                    .foregroundColor(isActive ? .statusRed : .textSecondary)
            }
        }
    }
}

struct AuthorCardView: View {
    let author: Author
    
    var body: some View {
        HStack(spacing: Spacing.spacing12) {
            // Author Avatar
            if let avatarURL = author.avatar, let url = URL(string: avatarURL) {
                AsyncImage(url: url) { image in
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                } placeholder: {
                    Circle()
                        .fill(Color.backgroundSecondary)
                        .overlay(
                            Image(systemName: "person.fill")
                                .foregroundColor(.textTertiary)
                        )
                }
                .frame(width: 48, height: 48)
                .clipShape(Circle())
            } else {
                Circle()
                    .fill(Color.backgroundSecondary)
                    .frame(width: 48, height: 48)
                    .overlay(
                        Image(systemName: "person.fill")
                            .foregroundColor(.textTertiary)
                    )
            }
            
            VStack(alignment: .leading) {
                Text("Yazar")
                    .font(.caption)
                    .foregroundColor(.textTertiary)
                
                Text(author.name)
                    .font(.bodyMedium)
                    .fontWeight(.medium)
                    .foregroundColor(.textPrimary)
            }
            
            Spacer()
        }
        .cardStyle()
    }
}

// MARK: - Share Sheet
struct ShareSheet: UIViewControllerRepresentable {
    let items: [Any]
    
    func makeUIViewController(context: Context) -> UIActivityViewController {
        let controller = UIActivityViewController(activityItems: items, applicationActivities: nil)
        return controller
    }
    
    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}

// MARK: - Preview
#if DEBUG
struct ArticleDetailView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            ArticleDetailView(article: Article.mock(
                title: "SwiftUI ile iOS Geliştirme Rehberi: Başlangıçtan İleri Seviyeye",
                summary: "iOS geliştirme dünyasında SwiftUI'nin gücünü keşfedin. Modern uygulamalar oluşturmak için kapsamlı rehber.",
                content: """
SwiftUI, Apple'ın 2019 yılında tanıttığı deklaratif kullanıcı arayüzü framework'üdür. Bu teknoloji, iOS, macOS, watchOS ve tvOS için modern uygulamalar geliştirmeyi kolaylaştırır.

## SwiftUI'nin Avantajları

SwiftUI'nin en büyük avantajları şunlardır:

• **Deklaratif Syntax**: UI'nızın nasıl görünmesi gerektiğini tanımlarsınız, nasıl yapılacağını değil
• **Live Preview**: Kod yazarken anında sonucu görme imkanı
• **Cross-Platform**: Tek kod ile birden fazla platformda çalışan uygulamalar
• **Modern Architecture**: MVVM pattern ile temiz kod mimarisi

## Temel Kavramlar

### State Yönetimi
SwiftUI'de state yönetimi için @State, @Binding, @ObservedObject gibi property wrapper'lar kullanılır. Bu araçlar sayesinde UI otomatik olarak güncellenir.

### Görünüm Oluşturma
SwiftUI'de her şey bir View'dır. VStack, HStack, ZStack gibi layout container'ları kullanarak karmaşık UI'lar oluşturabilirsiniz.

## Best Practices

1. **Küçük Bileşenler**: Karmaşık view'ları küçük, yeniden kullanılabilir bileşenlere ayırın
2. **State Minimizasyonu**: Sadece gerekli olan state'i tutun
3. **Performance**: @Published kullanımında dikkatli olun
4. **Testing**: MVVM pattern ile test edilebilir kod yazın

## Sonuç

SwiftUI, iOS geliştirme dünyasında devrim niteliğinde bir framework'tür. Doğru kullanıldığında hızlı, güvenilir ve bakımı kolay uygulamalar geliştirebilirsiniz.

Bu teknoloji ile geliştirme yaparken sürekli öğrenmeye devam edin ve Apple'ın en son güncellemelerini takip edin.
""",
                isBreaking: false
            ))
        }
        .preferredColorScheme(.light)
    }
}
#endif
