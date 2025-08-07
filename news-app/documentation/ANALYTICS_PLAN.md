# Analytics ve Tracking Planı

## Haber Uygulaması

### 1. Analytics Genel Bakış

#### 1.1 Analytics Hedefleri

- Kullanıcı davranışlarını anlama
- App performansını izleme
- Content engagement ölçme
- Business KPI'ları takip etme
- A/B test sonuçlarını analiz etme

#### 1.2 Analytics Araçları

- **Firebase Analytics**: Core analytics ve user behavior
- **Google Analytics 4 (GA4)**: Advanced analytics ve reporting
- **Firebase Crashlytics**: Crash reporting ve stability
- **Firebase Performance**: App performance monitoring
- **Firebase Remote Config**: A/B testing için

### 2. Key Performance Indicators (KPIs)

#### 2.1 User Engagement

| Metric                     | Description             | Target    |
| -------------------------- | ----------------------- | --------- |
| DAU (Daily Active Users)   | Günlük aktif kullanıcı  | 10,000+   |
| MAU (Monthly Active Users) | Aylık aktif kullanıcı   | 100,000+  |
| Session Duration           | Ortalama oturum süresi  | 5+ dakika |
| Sessions per User          | Kullanıcı başına oturum | 3+ günlük |
| Retention Rate (D1)        | 1 günlük geri dönüş     | %40+      |
| Retention Rate (D7)        | 7 günlük geri dönüş     | %20+      |
| Retention Rate (D30)       | 30 günlük geri dönüş    | %10+      |

#### 2.2 Content Engagement

| Metric               | Description               | Target    |
| -------------------- | ------------------------- | --------- |
| Article Views        | Haber görüntüleme sayısı  | -         |
| Read Completion Rate | Okuma tamamlama oranı     | %60+      |
| Time on Article      | Haber başına okuma süresi | 2+ dakika |
| Share Rate           | Paylaşım oranı            | %5+       |
| Comment Rate         | Yorum yapma oranı         | %2+       |
| Favorite Rate        | Favorileme oranı          | %10+      |

#### 2.3 Technical Performance

| Metric            | Description                | Target    |
| ----------------- | -------------------------- | --------- |
| App Load Time     | Uygulama açılış süresi     | <2 saniye |
| Crash-Free Rate   | Crash olmayan oturum oranı | %99.5+    |
| API Response Time | API yanıt süresi           | <500ms    |
| Image Load Time   | Görsel yüklenme süresi     | <1 saniye |

### 3. Event Tracking

#### 3.1 App Lifecycle Events

```swift
// App Launch
AnalyticsManager.logEvent(.appLaunch, parameters: [
    "app_version": Bundle.main.appVersion,
    "os_version": UIDevice.current.systemVersion,
    "device_model": UIDevice.current.model,
    "launch_type": "cold" // cold, warm, hot
])

// App Background/Foreground
AnalyticsManager.logEvent(.appBackground, parameters: [
    "session_duration": sessionDuration,
    "articles_viewed": articlesViewedInSession
])
```

#### 3.2 Navigation Events

```swift
// Screen View
AnalyticsManager.logEvent(.screenView, parameters: [
    "screen_name": "home",
    "screen_class": "HomeViewController",
    "previous_screen": "onboarding"
])

// Tab Selection
AnalyticsManager.logEvent(.tabSelected, parameters: [
    "tab_name": "categories",
    "tab_index": 1,
    "previous_tab": "home"
])
```

#### 3.3 Content Events

```swift
// Article View
AnalyticsManager.logEvent(.articleView, parameters: [
    "article_id": article.id,
    "article_title": article.title,
    "category": article.category.slug,
    "author": article.author.name,
    "published_date": article.publishedAt,
    "source": "home_feed", // home_feed, category, search, trending
    "position": feedPosition,
    "is_breaking": article.isBreaking
])

// Article Read Progress
AnalyticsManager.logEvent(.articleReadProgress, parameters: [
    "article_id": article.id,
    "read_percentage": 25, // 25%, 50%, 75%, 100%
    "time_spent": timeSpent,
    "scroll_depth": scrollPercentage
])

// Article Share
AnalyticsManager.logEvent(.articleShare, parameters: [
    "article_id": article.id,
    "share_platform": "twitter", // twitter, facebook, whatsapp, link
    "share_method": "native" // native, custom
])

// Article Favorite
AnalyticsManager.logEvent(.articleFavorite, parameters: [
    "article_id": article.id,
    "action": "add", // add, remove
    "total_favorites": totalFavoritesCount
])
```

#### 3.4 Search Events

```swift
// Search Query
AnalyticsManager.logEvent(.searchQuery, parameters: [
    "search_term": query,
    "search_source": "search_bar", // search_bar, voice_search
    "results_count": resultsCount,
    "has_results": resultsCount > 0
])

// Search Result Click
AnalyticsManager.logEvent(.searchResultClick, parameters: [
    "search_term": originalQuery,
    "article_id": selectedArticle.id,
    "result_position": position,
    "total_results": totalResults
])
```

#### 3.5 User Interaction Events

```swift
// Category Selection
AnalyticsManager.logEvent(.categorySelect, parameters: [
    "category_name": category.name,
    "category_slug": category.slug,
    "source": "category_grid" // category_grid, article_tag, filter
])

// Push Notification
AnalyticsManager.logEvent(.pushNotificationReceived, parameters: [
    "notification_type": "breaking", // breaking, daily, category
    "notification_id": notificationId,
    "article_id": articleId,
    "received_at": Date().iso8601String
])

AnalyticsManager.logEvent(.pushNotificationOpened, parameters: [
    "notification_type": "breaking",
    "notification_id": notificationId,
    "time_to_open": timeToOpen // seconds between receive and open
])
```

### 4. User Properties

#### 4.1 Static Properties

```swift
// Set user properties
AnalyticsManager.setUserProperty("premium", value: isPremiumUser)
AnalyticsManager.setUserProperty("registration_date", value: userRegistrationDate)
AnalyticsManager.setUserProperty("preferred_language", value: "tr")
AnalyticsManager.setUserProperty("notification_enabled", value: notificationsEnabled)
```

#### 4.2 Dynamic Properties

```swift
// Update dynamic properties
AnalyticsManager.setUserProperty("favorite_categories", value: favoriteCategories.joined(separator: ","))
AnalyticsManager.setUserProperty("total_articles_read", value: String(totalArticlesRead))
AnalyticsManager.setUserProperty("avg_session_duration", value: String(avgSessionDuration))
AnalyticsManager.setUserProperty("last_active_date", value: Date().iso8601String)
```

### 5. Custom Dimensions & Metrics

#### 5.1 GA4 Custom Dimensions

```swift
// Content-related dimensions
"content_category" // Haber kategorisi
"content_author" // Haber yazarı
"content_publish_date" // Yayın tarihi
"content_read_time" // Tahmini okuma süresi
"content_word_count" // Kelime sayısı

// User-related dimensions
"user_segment" // Yeni, aktif, churned
"user_tier" // Free, premium
"app_version" // Uygulama versiyonu
"device_type" // iPhone, iPad
"connection_type" // WiFi, cellular
```

#### 5.2 Custom Metrics

```swift
// Engagement metrics
"scroll_depth" // Sayfa scroll derinliği
"time_on_page" // Sayfada geçirilen süre
"tap_count" // Tap sayısı
"swipe_count" // Swipe sayısı

// Performance metrics
"load_time" // Yüklenme süresi
"error_count" // Hata sayısı
"api_response_time" // API yanıt süresi
```

### 6. Funnels & Goals

#### 6.1 Onboarding Funnel

```
App Install → App Launch → Permission Requests → Category Selection → First Article View → Registration
```

#### 6.2 Reading Funnel

```
Article Impression → Article Click → Article View → Read Start → Read 25% → Read 50% → Read 100%
```

#### 6.3 Engagement Funnel

```
Article Read → Like/Share → Comment → Follow Author → Subscribe to Category
```

### 7. Cohort Analysis

#### 7.1 Retention Cohorts

- Daily cohorts for first 30 days
- Weekly cohorts for first 12 weeks
- Monthly cohorts for first 12 months

#### 7.2 Behavior Cohorts

- Articles read per session
- Categories explored
- Time spent in app
- Feature usage patterns

### 8. A/B Testing

#### 8.1 Test Categories

- **UI/UX Tests**: Layout, colors, button placement
- **Content Tests**: Headline formats, image styles
- **Feature Tests**: New features, feature variations
- **Onboarding Tests**: Tutorial flows, permission requests

#### 8.2 Test Implementation

```swift
// Firebase Remote Config
let remoteConfig = RemoteConfig.remoteConfig()

// Get test variant
let articleCardStyle = remoteConfig.configValue(forKey: "article_card_style").stringValue ?? "default"

// Log test exposure
AnalyticsManager.logEvent(.abTestExposure, parameters: [
    "test_name": "article_card_redesign",
    "variant": articleCardStyle,
    "user_id": currentUser.id
])
```

### 9. Privacy & Compliance

#### 9.1 Data Collection Consent

```swift
// GDPR compliance
func requestAnalyticsConsent() {
    // Show consent dialog
    // Set analytics collection enabled based on user choice
    Analytics.setAnalyticsCollectionEnabled(userConsented)
}
```

#### 9.2 Data Anonymization

- IP address anonymization
- User ID hashing
- PII removal from events
- Data retention policies

### 10. Reporting & Dashboards

#### 10.1 Real-time Dashboard

- Current active users
- Top articles
- Breaking news performance
- System health metrics

#### 10.2 Daily Reports

- User engagement summary
- Content performance
- Technical metrics
- A/B test results

#### 10.3 Weekly/Monthly Reports

- Cohort analysis
- Trend analysis
- Business KPI review
- Growth metrics

### 11. Implementation

#### 11.1 Analytics Manager

```swift
protocol AnalyticsManagerProtocol {
    func logEvent(_ event: AnalyticsEvent, parameters: [String: Any]?)
    func setUserProperty(_ property: String, value: String?)
    func setUserId(_ userId: String?)
    func resetAnalyticsData()
}

class AnalyticsManager: AnalyticsManagerProtocol {
    private let firebaseAnalytics = Analytics.self
    private let ga4Analytics = GoogleAnalytics.shared

    func logEvent(_ event: AnalyticsEvent, parameters: [String: Any]? = nil) {
        // Log to Firebase Analytics
        firebaseAnalytics.logEvent(event.name, parameters: parameters)

        // Log to GA4
        ga4Analytics.logEvent(event.name, parameters: parameters)

        // Debug logging
        #if DEBUG
        print("Analytics Event: \(event.name), Parameters: \(parameters ?? [:])")
        #endif
    }
}
```

#### 11.2 Event Definitions

```swift
enum AnalyticsEvent {
    case appLaunch
    case screenView
    case articleView
    case articleShare
    case searchQuery
    case categorySelect

    var name: String {
        switch self {
        case .appLaunch: return "app_launch"
        case .screenView: return "screen_view"
        case .articleView: return "article_view"
        case .articleShare: return "article_share"
        case .searchQuery: return "search_query"
        case .categorySelect: return "category_select"
        }
    }
}
```

### 12. Data Validation

#### 12.1 Event Validation

- Parameter type validation
- Required parameter checks
- Value range validation
- PII detection and removal

#### 12.2 Quality Assurance

- Test environment analytics
- Staging data validation
- Production data monitoring
- Anomaly detection

---

**Doküman Versiyonu**: 1.0  
**Son Güncelleme**: 2025
**Sahip**: Eyüp Furkan Tüylü
