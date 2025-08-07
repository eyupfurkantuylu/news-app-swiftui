# Teknik Spesifikasyon

## Haber Uygulaması - SwiftUI

### 1. Sistem Mimarisi

#### 1.1 Genel Mimari

```
┌─────────────┐    ┌─────────────┐    ┌─────────────┐
│   SwiftUI   │    │  ViewModel  │    │   Service   │
│     View    │◄──►│   (MVVM)    │◄──►│    Layer    │
└─────────────┘    └─────────────┘    └─────────────┘
                                              │
                                      ┌─────────────┐
                                      │   Network   │
                                      │   Manager   │
                                      └─────────────┘
```

#### 1.2 Katman Yapısı

- **Presentation Layer**: SwiftUI Views
- **Business Logic Layer**: ViewModels
- **Service Layer**: API Services, Firebase Services
- **Data Layer**: Core Data, UserDefaults, Keychain

### 2. Proje Yapısı

```
news-app/
├── App/
│   ├── news_appApp.swift
│   └── AppDelegate.swift
├── Core/
│   ├── Constants/
│   ├── Extensions/
│   ├── Utilities/
│   └── Managers/
├── Features/
│   ├── Home/
│   │   ├── Views/
│   │   ├── ViewModels/
│   │   └── Models/
│   ├── ArticleDetail/
│   ├── Categories/
│   ├── Search/
│   ├── Favorites/
│   └── Settings/
├── Services/
│   ├── NetworkService/
│   ├── FirebaseService/
│   ├── AnalyticsService/
│   └── LocalStorageService/
├── Resources/
│   ├── Assets.xcassets/
│   ├── Localizable.strings/
│   └── Info.plist
└── Supporting Files/
```

### 3. Veri Modelleri

#### 3.1 Article Model

```swift
struct Article: Codable, Identifiable {
    let id: String
    let title: String
    let summary: String
    let content: String
    let imageURL: String?
    let author: String
    let publishedDate: Date
    let category: Category
    let tags: [String]
    let viewCount: Int
    let isFavorite: Bool
}
```

#### 3.2 Category Model

```swift
struct Category: Codable, Identifiable {
    let id: String
    let name: String
    let slug: String
    let color: String
    let icon: String
}
```

### 4. Network Layer

#### 4.1 API Endpoints

```swift
enum APIEndpoint {
    case articles(page: Int, category: String?)
    case articleDetail(id: String)
    case categories
    case search(query: String, page: Int)
    case trending

    var path: String { ... }
    var method: HTTPMethod { ... }
}
```

#### 4.2 Network Manager

```swift
protocol NetworkManagerProtocol {
    func fetch<T: Codable>(_ endpoint: APIEndpoint) async throws -> T
    func fetchImage(url: String) async throws -> Data
}

class NetworkManager: NetworkManagerProtocol {
    // Alamofire implementation
}
```

### 5. Firebase Entegrasyonu

#### 5.1 Firebase Services

```swift
class FirebaseManager {
    // Analytics
    func logEvent(_ event: AnalyticsEvent)

    // Crashlytics
    func logError(_ error: Error)

    // Remote Config
    func fetchRemoteConfig() async

    // Push Notifications
    func registerForNotifications()

    // Dynamic Links
    func createDynamicLink(for article: Article) -> URL?
    func handleDynamicLink(_ url: URL) -> Article?
}
```

#### 5.2 Analytics Events

```swift
enum AnalyticsEvent {
    case articleView(articleId: String, category: String)
    case articleShare(articleId: String, platform: String)
    case categorySelect(categoryName: String)
    case searchPerformed(query: String)
    case favoriteAdded(articleId: String)
    case appLaunch
    case sessionStart
}
```

### 6. State Management

#### 6.1 App State

```swift
@MainActor
class AppState: ObservableObject {
    @Published var isLoading = false
    @Published var selectedCategory: Category?
    @Published var networkStatus: NetworkStatus = .connected
    @Published var userPreferences: UserPreferences
}
```

#### 6.2 ViewModels

```swift
@MainActor
class HomeViewModel: ObservableObject {
    @Published var articles: [Article] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let networkManager: NetworkManagerProtocol
    private let analyticsManager: AnalyticsManagerProtocol
}
```

### 7. UI Components

#### 7.1 Reusable Components

```swift
// ArticleCard
struct ArticleCard: View {
    let article: Article
    let onTap: (Article) -> Void
}

// LoadingView
struct LoadingView: View { }

// ErrorView
struct ErrorView: View {
    let message: String
    let onRetry: () -> Void
}
```

#### 7.2 Navigation

```swift
enum NavigationDestination {
    case articleDetail(Article)
    case categoryArticles(Category)
    case search
    case favorites
    case settings
    case deepLink(URL)
}
```

### 8. Caching Strategy

#### 8.1 Image Caching

```swift
// Kingfisher configuration
KingfisherManager.shared.cache.diskStorage.config.expiration = .days(7)
KingfisherManager.shared.cache.memoryStorage.config.totalCostLimit = 100 * 1024 * 1024
```

#### 8.2 Data Caching

```swift
class CacheManager {
    func cacheArticles(_ articles: [Article], for category: String)
    func getCachedArticles(for category: String) -> [Article]?
    func clearExpiredCache()
}
```

### 9. Offline Support

#### 9.1 Core Data Stack

```swift
class CoreDataManager {
    lazy var persistentContainer: NSPersistentContainer = { ... }

    func saveContext()
    func fetchOfflineArticles() -> [Article]
    func saveArticlesForOffline(_ articles: [Article])
}
```

### 10. Error Handling

#### 10.1 Error Types

```swift
enum AppError: Error, LocalizedError {
    case networkError(NetworkError)
    case parsingError
    case noInternetConnection
    case serverError(Int)
    case unknownError

    var errorDescription: String? { ... }
}
```

### 11. Performance Optimizations

#### 11.1 Memory Management

- Lazy loading for images
- Pagination implementation
- View recycling
- Memory cache limits

#### 11.2 Network Optimizations

- Request debouncing
- Background downloading
- Compression
- CDN integration

### 12. Testing Strategy

#### 12.1 Unit Tests

- ViewModel tests
- Service layer tests
- Utility function tests

#### 12.2 UI Tests

- Navigation flow tests
- User interaction tests
- Accessibility tests

### 13. Build Configuration

#### 13.1 Schemes

- Debug: Development environment
- Staging: Test environment
- Release: Production environment

#### 13.2 Environment Variables

```swift
enum Environment {
    static let apiBaseURL = Bundle.main.object(forInfoDictionaryKey: "API_BASE_URL") as! String
    static let googleAnalyticsID = Bundle.main.object(forInfoDictionaryKey: "GA_TRACKING_ID") as! String
}
```

### 14. Security Considerations

#### 14.1 Data Protection

- API key protection
- SSL pinning
- Keychain usage for sensitive data
- Input validation

#### 14.2 Privacy

- User consent management
- Data minimization
- Secure data transmission

---

**Doküman Versiyonu**: 1.0  
**Son Güncelleme**: 2025  
**Sahip**: Eyüp Furkan Tüylü
