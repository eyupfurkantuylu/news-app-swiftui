# API Spesifikasyonu

## Haber Uygulaması Backend API

### 1. Genel Bilgiler

#### 1.1 Base URL

```
Production: https://api.newsapp.com/v1
Staging: https://staging-api.newsapp.com/v1
Development: https://dev-api.newsapp.com/v1
```

#### 1.2 Authentication

```
Authorization: Bearer <JWT_TOKEN>
Content-Type: application/json
X-API-Key: <API_KEY>
```

#### 1.3 Rate Limiting

- 1000 requests/hour per user
- 100 requests/minute per IP
- Headers: `X-RateLimit-Limit`, `X-RateLimit-Remaining`

### 2. Response Format

#### 2.1 Başarılı Response

```json
{
  "success": true,
  "data": { ... },
  "message": "Success",
  "timestamp": "2024-01-01T00:00:00Z"
}
```

#### 2.2 Hata Response

```json
{
  "success": false,
  "error": {
    "code": "INVALID_REQUEST",
    "message": "Invalid request parameters",
    "details": { ... }
  },
  "timestamp": "2024-01-01T00:00:00Z"
}
```

#### 2.3 Pagination

```json
{
  "success": true,
  "data": [...],
  "pagination": {
    "page": 1,
    "pageSize": 20,
    "totalPages": 10,
    "totalItems": 200,
    "hasNext": true,
    "hasPrevious": false
  }
}
```

### 3. Endpoints

#### 3.1 Articles

##### GET /articles

Haber listesini getirir

**Parameters:**

- `page` (int, optional): Sayfa numarası (default: 1)
- `pageSize` (int, optional): Sayfa boyutu (default: 20, max: 100)
- `category` (string, optional): Kategori slug'ı
- `sort` (string, optional): Sıralama (`latest`, `popular`, `trending`)
- `language` (string, optional): Dil kodu (default: `tr`)

**Response:**

```json
{
  "success": true,
  "data": [
    {
      "id": "uuid-string",
      "title": "Haber Başlığı",
      "summary": "Haber özeti...",
      "content": "Tam haber içeriği...",
      "imageUrl": "https://cdn.newsapp.com/images/123.jpg",
      "thumbnailUrl": "https://cdn.newsapp.com/thumbnails/123.jpg",
      "author": {
        "id": "author-uuid",
        "name": "Yazar Adı",
        "avatar": "https://cdn.newsapp.com/avatars/author.jpg"
      },
      "category": {
        "id": "category-uuid",
        "name": "Teknoloji",
        "slug": "teknoloji",
        "color": "#FF5722"
      },
      "tags": ["apple", "iphone", "teknoloji"],
      "publishedAt": "2024-01-01T12:00:00Z",
      "updatedAt": "2024-01-01T12:30:00Z",
      "viewCount": 1250,
      "shareCount": 45,
      "commentCount": 12,
      "readTime": 3,
      "isBreaking": false,
      "isFeatured": true,
      "status": "published"
    }
  ],
  "pagination": { ... }
}
```

##### GET /articles/{id}

Belirli bir haberin detayını getirir

**Response:**

```json
{
  "success": true,
  "data": {
    "id": "uuid-string",
    "title": "Haber Başlığı",
    "summary": "Haber özeti...",
    "content": "Tam haber içeriği...",
    "imageUrl": "https://cdn.newsapp.com/images/123.jpg",
    "imageGallery": [
      "https://cdn.newsapp.com/gallery/1.jpg",
      "https://cdn.newsapp.com/gallery/2.jpg"
    ],
    "videoUrl": "https://cdn.newsapp.com/videos/123.mp4",
    "author": { ... },
    "category": { ... },
    "tags": [...],
    "publishedAt": "2024-01-01T12:00:00Z",
    "viewCount": 1250,
    "relatedArticles": [
      {
        "id": "related-uuid",
        "title": "İlgili Haber",
        "imageUrl": "https://cdn.newsapp.com/thumbnails/related.jpg",
        "publishedAt": "2024-01-01T10:00:00Z"
      }
    ],
    "seo": {
      "metaTitle": "SEO Başlık",
      "metaDescription": "SEO Açıklama",
      "keywords": ["keyword1", "keyword2"]
    }
  }
}
```

#### 3.2 Categories

##### GET /categories

Kategori listesini getirir

**Response:**

```json
{
  "success": true,
  "data": [
    {
      "id": "uuid-string",
      "name": "Teknoloji",
      "slug": "teknoloji",
      "description": "Teknoloji haberleri",
      "color": "#FF5722",
      "icon": "tech-icon",
      "imageUrl": "https://cdn.newsapp.com/categories/tech.jpg",
      "articleCount": 150,
      "isActive": true,
      "sortOrder": 1
    }
  ]
}
```

#### 3.3 Search

##### GET /search

Haber arama

**Parameters:**

- `q` (string, required): Arama terimi
- `page` (int, optional): Sayfa numarası
- `pageSize` (int, optional): Sayfa boyutu
- `category` (string, optional): Kategori filtresi
- `dateFrom` (string, optional): Tarih filtresi (ISO 8601)
- `dateTo` (string, optional): Tarih filtresi (ISO 8601)
- `sort` (string, optional): Sıralama (`relevance`, `date`, `popularity`)

**Response:**

```json
{
  "success": true,
  "data": {
    "articles": [...],
    "suggestions": ["alternatif arama", "önerilen terim"],
    "filters": {
      "categories": [
        {
          "slug": "teknoloji",
          "name": "Teknoloji",
          "count": 25
        }
      ],
      "authors": [...],
      "dateRanges": [...]
    }
  },
  "pagination": { ... }
}
```

#### 3.4 Trending

##### GET /trending

Popüler/trend haberler

**Parameters:**

- `period` (string, optional): Zaman aralığı (`1h`, `24h`, `7d`, `30d`)
- `limit` (int, optional): Sonuç sayısı (default: 10, max: 50)

**Response:**

```json
{
  "success": true,
  "data": [
    {
      "rank": 1,
      "article": { ... },
      "trendScore": 95.5,
      "changeFromPrevious": "+5"
    }
  ]
}
```

#### 3.5 Breaking News

##### GET /breaking

Son dakika haberleri

**Response:**

```json
{
  "success": true,
  "data": [
    {
      "id": "breaking-uuid",
      "title": "Son Dakika: ...",
      "summary": "Kısa özet",
      "imageUrl": "https://cdn.newsapp.com/breaking/123.jpg",
      "publishedAt": "2024-01-01T12:00:00Z",
      "severity": "high",
      "isActive": true
    }
  ]
}
```

#### 3.6 User Preferences

##### GET /user/preferences

Kullanıcı tercihlerini getirir

**Response:**

```json
{
  "success": true,
  "data": {
    "favoriteCategories": ["teknoloji", "spor"],
    "blockedCategories": ["magazin"],
    "notificationSettings": {
      "breaking": true,
      "daily": false,
      "categories": ["teknoloji"]
    },
    "readingSettings": {
      "fontSize": "medium",
      "theme": "auto"
    }
  }
}
```

##### PUT /user/preferences

Kullanıcı tercihlerini günceller

**Request Body:**

```json
{
  "favoriteCategories": ["teknoloji", "spor"],
  "notificationSettings": {
    "breaking": true,
    "daily": false
  }
}
```

#### 3.7 Favorites

##### GET /user/favorites

Favori haberleri getirir

**Response:**

```json
{
  "success": true,
  "data": [...],
  "pagination": { ... }
}
```

##### POST /user/favorites

Haberi favorilere ekler

**Request Body:**

```json
{
  "articleId": "uuid-string"
}
```

##### DELETE /user/favorites/{articleId}

Haberi favorilerden çıkarır

#### 3.8 Dynamic Links

##### GET /links/{linkId}

Dynamic link detayını getirir

**Response:**

```json
{
  "success": true,
  "data": {
    "linkId": "abc123",
    "targetType": "article", // article, category, home
    "targetId": "article-uuid",
    "webUrl": "https://newsapp.com/article/123",
    "mobileUrl": "newsapp://article/123",
    "metadata": {
      "title": "Haber Başlığı",
      "description": "Haber özeti",
      "imageUrl": "https://cdn.newsapp.com/images/123.jpg"
    },
    "analytics": {
      "clickCount": 150,
      "platform": "web"
    }
  }
}
```

##### POST /links

Yeni dynamic link oluşturur

**Request Body:**

```json
{
  "targetType": "article",
  "targetId": "article-uuid",
  "customParameters": {
    "utm_source": "share",
    "utm_medium": "social"
  }
}
```

#### 3.9 Analytics

##### POST /analytics/events

Analytics event gönderir

**Request Body:**

```json
{
  "events": [
    {
      "type": "article_view",
      "articleId": "uuid-string",
      "timestamp": "2024-01-01T12:00:00Z",
      "metadata": {
        "source": "home_feed",
        "position": 3
      }
    }
  ]
}
```

### 4. Error Codes

| Code                  | HTTP Status | Description                  |
| --------------------- | ----------- | ---------------------------- |
| `INVALID_REQUEST`     | 400         | Geçersiz istek parametreleri |
| `UNAUTHORIZED`        | 401         | Yetkilendirme hatası         |
| `FORBIDDEN`           | 403         | Erişim yasak                 |
| `NOT_FOUND`           | 404         | Kaynak bulunamadı            |
| `RATE_LIMITED`        | 429         | Rate limit aşıldı            |
| `SERVER_ERROR`        | 500         | Sunucu hatası                |
| `SERVICE_UNAVAILABLE` | 503         | Servis kullanılamaz          |

### 5. Webhook Events

#### 5.1 Article Published

```json
{
  "event": "article.published",
  "data": {
    "articleId": "uuid-string",
    "title": "Haber Başlığı",
    "category": "teknoloji",
    "isBreaking": false
  },
  "timestamp": "2024-01-01T12:00:00Z"
}
```

#### 5.2 Breaking News

```json
{
  "event": "breaking.created",
  "data": {
    "articleId": "uuid-string",
    "title": "Son Dakika: ...",
    "severity": "high"
  },
  "timestamp": "2024-01-01T12:00:00Z"
}
```

### 6. SDK Requirements

#### 6.1 Request Headers

```
User-Agent: NewsApp/1.0 (iOS)
Accept-Language: tr-TR
X-App-Version: 1.0.0
X-Device-ID: unique-device-id
```

#### 6.2 Response Caching

- Articles: 5 minutes
- Categories: 1 hour
- Trending: 10 minutes
- Breaking: No cache

### 7. Data Models

#### 7.1 Article

```typescript
interface Article {
  id: string;
  title: string;
  summary: string;
  content: string;
  imageUrl?: string;
  thumbnailUrl?: string;
  author: Author;
  category: Category;
  tags: string[];
  publishedAt: string;
  updatedAt: string;
  viewCount: number;
  shareCount: number;
  readTime: number;
  isBreaking: boolean;
  isFeatured: boolean;
}
```

#### 7.2 Category

```typescript
interface Category {
  id: string;
  name: string;
  slug: string;
  description: string;
  color: string;
  icon: string;
  imageUrl?: string;
  articleCount: number;
  isActive: boolean;
}
```

---

**API Versiyonu**: v1.0  
**Son Güncelleme**: 2025
**Sahip**: Eyüp Furkan Tüylü
