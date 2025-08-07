# Design System & UI Guidelines

## Haber Uygulaması

### 1. Genel Tasarım Prensipleri

#### 1.1 Tasarım Felsefesi

- **Minimal ve Temiz**: Karmaşık değil, sade arayüz
- **Content-First**: İçeriğin ön planda olması
- **Accessible**: Herkes için erişilebilir tasarım
- **Responsive**: Tüm ekran boyutlarında uyumlu

#### 1.2 Tasarım Hedefleri

- Hızlı ve kolay okuma deneyimi
- Görsel hiyerarşinin net olması
- Consistent kullanıcı deneyimi
- Native iOS deneyimi

### 2. Renk Paleti

#### 2.1 Primary Colors

```swift
// Monochrome Design - Black & White Theme
static let primaryBlack = Color(hex: "#000000")     // Primary actions
static let primaryWhite = Color(hex: "#FFFFFF")     // Background
static let accentGray = Color(hex: "#6B7280")       // Secondary actions

// Status Colors (minimal color usage)
static let statusRed = Color(hex: "#DC2626")        // Breaking News only
static let statusGreen = Color(hex: "#059669")      // Success states only
```

#### 2.2 Neutral Colors

```swift
// Light Mode - Black & White Theme
static let textPrimary = Color(hex: "#000000")      // Ana başlıklar
static let textSecondary = Color(hex: "#374151")    // İçerik metni
static let textTertiary = Color(hex: "#6B7280")     // Yardımcı bilgiler
static let backgroundPrimary = Color(hex: "#FFFFFF")
static let backgroundSecondary = Color(hex: "#F9FAFB")

// Dark Mode - Inverted Black & White
static let textPrimaryDark = Color(hex: "#FFFFFF")
static let textSecondaryDark = Color(hex: "#D1D5DB")
static let textTertiaryDark = Color(hex: "#9CA3AF")
static let backgroundPrimaryDark = Color(hex: "#000000")
static let backgroundSecondaryDark = Color(hex: "#111827")
```

#### 2.3 Category Colors

```swift
// Black & White Theme - No Category Colors
// Categories distinguished by typography and layout only
static let categoryIndicator = Color(hex: "#000000")     // Black border/underline
static let categoryBackground = Color(hex: "#F3F4F6")    // Light gray background
static let categoryText = Color(hex: "#000000")          // Black text

// Dark Mode
static let categoryIndicatorDark = Color(hex: "#FFFFFF")
static let categoryBackgroundDark = Color(hex: "#1F2937")
static let categoryTextDark = Color(hex: "#FFFFFF")
```

#### 2.4 Semantic Colors

```swift
// Minimal semantic colors for essential states only
static let success = Color(hex: "#000000")          // Black for success (checkmarks, etc.)
static let warning = Color(hex: "#6B7280")          // Gray for warnings
static let error = Color(hex: "#DC2626")            // Red for errors (only exception)
static let info = Color(hex: "#374151")             // Dark gray for info
```

### 3. Typography

#### 3.1 Font Stack

```swift
// San Francisco (iOS System Font)
static let fontFamily = Font.system(.body, design: .default)

// Custom weights
static let fontLight = Font.system(.body, design: .default, weight: .light)
static let fontRegular = Font.system(.body, design: .default, weight: .regular)
static let fontMedium = Font.system(.body, design: .default, weight: .medium)
static let fontSemiBold = Font.system(.body, design: .default, weight: .semibold)
static let fontBold = Font.system(.body, design: .default, weight: .bold)
```

#### 3.2 Type Scale

```swift
// Headlines
static let headlineXLarge = Font.system(.largeTitle, weight: .bold)    // 34pt
static let headlineLarge = Font.system(.title, weight: .bold)          // 28pt
static let headlineMedium = Font.system(.title2, weight: .semibold)    // 22pt
static let headlineSmall = Font.system(.title3, weight: .semibold)     // 20pt

// Body Text
static let bodyLarge = Font.system(.body, weight: .regular)            // 17pt
static let bodyMedium = Font.system(.callout, weight: .regular)        // 16pt
static let bodySmall = Font.system(.subheadline, weight: .regular)     // 15pt

// Supporting Text
static let caption = Font.system(.caption, weight: .regular)           // 12pt
static let footnote = Font.system(.footnote, weight: .regular)         // 13pt
```

#### 3.3 Line Height & Spacing

```swift
extension Font {
    func lineSpacing(_ spacing: CGFloat) -> Font {
        // Custom line spacing implementation
    }
}

// Recommended line heights
static let tightLineHeight: CGFloat = 1.2    // Headlines
static let normalLineHeight: CGFloat = 1.4   // Body text
static let relaxedLineHeight: CGFloat = 1.6  // Reading content
```

### 4. Spacing System

#### 4.1 Base Unit

```swift
// 8-point grid system
static let baseUnit: CGFloat = 8

// Spacing values
static let spacing2 = baseUnit * 0.25  // 2pt
static let spacing4 = baseUnit * 0.5   // 4pt
static let spacing8 = baseUnit         // 8pt
static let spacing12 = baseUnit * 1.5  // 12pt
static let spacing16 = baseUnit * 2    // 16pt
static let spacing24 = baseUnit * 3    // 24pt
static let spacing32 = baseUnit * 4    // 32pt
static let spacing48 = baseUnit * 6    // 48pt
static let spacing64 = baseUnit * 8    // 64pt
```

#### 4.2 Component Spacing

```swift
// Cards
static let cardPadding = spacing16
static let cardSpacing = spacing12

// Lists
static let listItemPadding = spacing16
static let listItemSpacing = spacing8

// Screens
static let screenPadding = spacing16
static let sectionSpacing = spacing32
```

### 5. UI Components

#### 5.1 Cards

##### Article Card

```swift
struct ArticleCard: View {
    let article: Article

    var body: some View {
        VStack(alignment: .leading, spacing: spacing12) {
            // Image
            AsyncImage(url: article.imageURL) { image in
                image
                    .resizable()
                    .aspectRatio(16/9, contentMode: .fill)
            } placeholder: {
                Rectangle()
                    .fill(Color.gray.opacity(0.3))
                    .aspectRatio(16/9, contentMode: .fill)
            }
            .clipShape(RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading, spacing: spacing8) {
                // Category
                Text(article.category.name)
                    .font(.caption)
                    .foregroundColor(.textPrimary)
                    .fontWeight(.medium)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.backgroundSecondary)
                    .clipShape(RoundedRectangle(cornerRadius: 4))

                // Title
                Text(article.title)
                    .font(.headlineSmall)
                    .foregroundColor(.textPrimary)
                    .lineLimit(3)

                // Meta info
                HStack {
                    Text(article.author.name)
                        .font(.caption)
                        .foregroundColor(.textTertiary)

                    Spacer()

                    Text(article.publishedAt.timeAgo)
                        .font(.caption)
                        .foregroundColor(.textTertiary)
                }
            }
            .padding(.horizontal, spacing16)
            .padding(.bottom, spacing16)
        }
        .background(Color.backgroundPrimary)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
    }
}
```

#### 5.2 Navigation

##### Tab Bar

```swift
struct MainTabView: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem {
                    Image(systemName: "house")
                    Text("Anasayfa")
                }
                .tag(0)

            CategoriesView()
                .tabItem {
                    Image(systemName: "square.grid.2x2")
                    Text("Kategoriler")
                }
                .tag(1)

            SearchView()
                .tabItem {
                    Image(systemName: "magnifyingglass")
                    Text("Arama")
                }
                .tag(2)

            FavoritesView()
                .tabItem {
                    Image(systemName: "heart")
                    Text("Favoriler")
                }
                .tag(3)
        }
        .accentColor(.primaryBlack)
    }
}
```

#### 5.3 Loading States

##### Skeleton Loading

```swift
struct SkeletonView: View {
    @State private var isAnimating = false

    var body: some View {
        Rectangle()
            .fill(
                LinearGradient(
                    colors: [
                        Color.gray.opacity(0.3),
                        Color.gray.opacity(0.1),
                        Color.gray.opacity(0.3)
                    ],
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .animation(
                Animation.easeInOut(duration: 1.5)
                    .repeatForever(autoreverses: false),
                value: isAnimating
            )
            .onAppear {
                isAnimating = true
            }
    }
}
```

### 6. Icons & Imagery

#### 6.1 Icon System

```swift
// SF Symbols usage
enum AppIcons {
    static let home = "house"
    static let categories = "square.grid.2x2"
    static let search = "magnifyingglass"
    static let favorites = "heart"
    static let share = "square.and.arrow.up"
    static let bookmark = "bookmark"
    static let settings = "gearshape"
    static let back = "chevron.left"
    static let close = "xmark"
    static let refresh = "arrow.clockwise"
}
```

#### 6.2 Image Guidelines

- **Aspect Ratio**: 16:9 for article images
- **Quality**: Minimum 720p, prefer 1080p
- **Format**: WebP for efficiency, JPEG fallback
- **Loading**: Progressive loading with blur effect
- **Caching**: Aggressive caching with Kingfisher

### 7. Animation & Transitions

#### 7.1 Duration Standards

```swift
static let animationFast: Double = 0.2      // Button taps
static let animationMedium: Double = 0.3     // View transitions
static let animationSlow: Double = 0.5      // Page transitions
```

#### 7.2 Easing Curves

```swift
static let easeInOut = Animation.easeInOut(duration: animationMedium)
static let spring = Animation.spring(response: 0.6, dampingFraction: 0.8)
static let bouncy = Animation.spring(response: 0.5, dampingFraction: 0.6)
```

#### 7.3 Common Animations

```swift
// Fade transition
.transition(.opacity.animation(easeInOut))

// Scale transition
.transition(.scale.animation(spring))

// Slide transition
.transition(.slide.animation(easeInOut))
```

### 8. Accessibility

#### 8.1 Dynamic Type Support

```swift
extension Font {
    static func scaledFont(size: CGFloat, weight: Font.Weight = .regular) -> Font {
        return .system(size: size, weight: weight, design: .default)
    }
}
```

#### 8.2 VoiceOver Support

```swift
// Accessibility labels
.accessibilityLabel("Haber başlığı: \(article.title)")
.accessibilityHint("Haber detayını görüntülemek için çift dokunun")
.accessibilityAddTraits(.isButton)
```

#### 8.3 Color Contrast

- Minimum contrast ratio: 4.5:1 for normal text
- Minimum contrast ratio: 3:1 for large text
- Support for high contrast mode

### 9. Dark Mode

#### 9.1 Color Adaptation

```swift
extension Color {
    static let adaptiveBackground = Color(UIColor.systemBackground)
    static let adaptiveText = Color(UIColor.label)
    static let adaptiveSecondaryText = Color(UIColor.secondaryLabel)
}
```

#### 9.2 Image Adaptation

- Provide dark mode variants for illustrations
- Adjust image opacity in dark mode
- Use appropriate blending modes

### 10. Responsive Design

#### 10.1 Breakpoints

```swift
enum DeviceSize {
    case compact    // iPhone SE, iPhone 12 mini
    case regular    // iPhone 12, 13, 14
    case large      // iPhone 12 Pro Max, 14 Plus
    case extraLarge // iPad
}
```

#### 10.2 Layout Adaptation

```swift
@ViewBuilder
func adaptiveLayout<Content: View>(@ViewBuilder content: () -> Content) -> some View {
    GeometryReader { geometry in
        if geometry.size.width < 768 {
            // Phone layout
            VStack { content() }
        } else {
            // iPad layout
            HStack { content() }
        }
    }
}
```

---

**Doküman Versiyonu**: 1.0  
**Son Güncelleme**: 2025
**Sahip**: Eyüp Furkan Tüylü
