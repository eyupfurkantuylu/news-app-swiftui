//
//  HomeView.swift
//  news-app
//
//  Created by Eyüp Furkan Tüylü on 7.08.2025.
//

import SwiftUI

// MARK: - Home View following SwiftUI best practices
struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    @State private var searchText = ""
    @State private var showingSearchSheet = false
    
    var body: some View {
        NavigationView {
            ScrollView {
                LazyVStack(spacing: Spacing.spacing16) {
                    // Breaking News Section
                    if !viewModel.breakingNews.isEmpty {
                        BreakingNewsSection(articles: viewModel.breakingNews) { article in
                            viewModel.selectArticle(article)
                        }
                    }
                    
                    // Main Articles List
                    ForEach(viewModel.filteredArticles) { article in
                        NavigationLink(destination: ArticleDetailView(article: article)) {
                            ArticleCardContent(article: article)
                        }
                        .buttonStyle(PlainButtonStyle())
                        .onTapGesture {
                            viewModel.selectArticle(article)
                        }
                    }
                }
                .padding(.horizontal, Spacing.screenPadding)
                .padding(.top, Spacing.spacing8)
            }
            .refreshable {
                viewModel.refreshArticles()
            }
            .navigationTitle("Haberler")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showingSearchSheet = true
                    }) {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.primaryBlack)
                    }
                }
            }
            .overlay {
                if viewModel.isLoading && viewModel.articles.isEmpty {
                    LoadingView()
                }
            }
            .overlay {
                if let errorMessage = viewModel.errorMessage {
                    ErrorView(message: errorMessage) {
                        viewModel.loadArticles(forceRefresh: true)
                    }
                }
            }
        }
        .sheet(isPresented: $showingSearchSheet) {
            SearchView()
        }
        .task {
            if viewModel.articles.isEmpty {
                viewModel.loadArticles()
            }
        }
    }
}

// MARK: - Breaking News Section
struct BreakingNewsSection: View {
    let articles: [Article]
    let onArticleTap: (Article) -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.spacing12) {
            // Section Header
            HStack {
                HStack(spacing: 8) {
                    Image(systemName: "exclamationmark.triangle.fill")
                        .foregroundColor(.statusRed)
                    
                    Text("SON DAKİKA")
                        .font(.headlineSmall)
                        .fontWeight(.bold)
                        .foregroundColor(.textPrimary)
                }
                
                Spacer()
            }
            .padding(.horizontal, Spacing.screenPadding)
            
            // Breaking News Horizontal Scroll
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: Spacing.spacing12) {
                    ForEach(articles) { article in
                        NavigationLink(destination: ArticleDetailView(article: article)) {
                            BreakingNewsCardContent(article: article)
                        }
                        .buttonStyle(PlainButtonStyle())
                        .onTapGesture {
                            onArticleTap(article)
                        }
                    }
                }
                .padding(.horizontal, Spacing.screenPadding)
            }
        }
    }
}

// MARK: - Breaking News Card
struct BreakingNewsCard: View {
    let article: Article
    let onTap: () -> Void
    
    var body: some View {
        BreakingNewsCardContent(article: article)
            .contentShape(Rectangle())
            .onTapGesture {
                onTap()
            }
    }
}

// MARK: - Breaking News Card Content (without gesture handling)
struct BreakingNewsCardContent: View {
    let article: Article
    
    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.spacing8) {
            // Image
            AsyncImage(url: article.imageURL) { image in
                image
                    .resizable()
                    .aspectRatio(4/3, contentMode: .fill)
            } placeholder: {
                Rectangle()
                    .fill(Color.gray.opacity(0.3))
                    .aspectRatio(4/3, contentMode: .fill)
            }
            .frame(width: 200)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            
            // Title
            Text(article.title)
                .font(.bodyMedium)
                .fontWeight(.semibold)
                .foregroundColor(.textPrimary)
                .lineLimit(2)
                .multilineTextAlignment(.leading)
                .frame(width: 200, alignment: .leading)
            
            // Time
            Text(article.publishedDate.timeAgo)
                .font(.caption)
                .foregroundColor(.textTertiary)
        }
    }
}

// MARK: - Loading View
struct LoadingView: View {
    var body: some View {
        VStack(spacing: Spacing.spacing16) {
            ProgressView()
                .progressViewStyle(CircularProgressViewStyle(tint: .primaryBlack))
                .scaleEffect(1.2)
            
            Text("Haberler yükleniyor...")
                .font(.bodyMedium)
                .foregroundColor(.textSecondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.backgroundPrimary.opacity(0.8))
    }
}

// MARK: - Error View
struct ErrorView: View {
    let message: String
    let onRetry: () -> Void
    
    var body: some View {
        VStack(spacing: Spacing.spacing16) {
            Image(systemName: "exclamationmark.triangle")
                .font(.system(size: 48))
                .foregroundColor(.error)
            
            Text("Bir hata oluştu")
                .font(.headlineSmall)
                .fontWeight(.semibold)
                .foregroundColor(.textPrimary)
            
            Text(message)
                .font(.bodyMedium)
                .foregroundColor(.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, Spacing.spacing32)
            
            Button(action: onRetry) {
                Text("Tekrar Dene")
                    .font(.bodyMedium)
                    .fontWeight(.medium)
                    .foregroundColor(.white)
                    .padding(.horizontal, Spacing.spacing24)
                    .padding(.vertical, Spacing.spacing12)
                    .background(Color.primaryBlack)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.backgroundPrimary.opacity(0.8))
    }
}

// MARK: - Placeholder Search View
struct SearchView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            VStack {
                Text("Arama özelliği yakında gelecek!")
                    .font(.headlineSmall)
                    .foregroundColor(.textSecondary)
            }
            .navigationTitle("Arama")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Kapat") {
                        dismiss()
                    }
                }
            }
        }
    }
}

// MARK: - Preview
#Preview {
    HomeView()
}
