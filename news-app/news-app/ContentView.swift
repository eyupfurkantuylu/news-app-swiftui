//
//  ContentView.swift
//  news-app
//
//  Created by Eyüp Furkan Tüylü on 7.08.2025.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Image(systemName: "house")
                    Text("Anasayfa")
                }
            
            PlaceholderView(title: "Kategoriler", icon: "square.grid.2x2")
                .tabItem {
                    Image(systemName: "square.grid.2x2")
                    Text("Kategoriler")
                }
            
            PlaceholderView(title: "Arama", icon: "magnifyingglass")
                .tabItem {
                    Image(systemName: "magnifyingglass")
                    Text("Arama")
                }
            
            PlaceholderView(title: "Favoriler", icon: "heart")
                .tabItem {
                    Image(systemName: "heart")
                    Text("Favoriler")
                }
        }
        .accentColor(.primaryBlack) // Black accent color for monochrome theme
    }
}

// MARK: - Placeholder View for other tabs
struct PlaceholderView: View {
    let title: String
    let icon: String
    
    var body: some View {
        NavigationView {
            VStack(spacing: Spacing.spacing16) {
                Image(systemName: icon)
                    .font(.system(size: 48))
                    .foregroundColor(.textTertiary)
                
                Text("\(title) özelliği yakında gelecek!")
                    .font(.headlineSmall)
                    .foregroundColor(.textSecondary)
                    .multilineTextAlignment(.center)
            }
            .navigationTitle(title)
        }
    }
}

#Preview {
    ContentView()
}
