# 📚 Dokumentasi Lengkap - Aplikasi Parenting Digital

## 📖 Daftar Isi
1. [Overview](#overview)
2. [Arsitektur](#arsitektur)
3. [Panduan Setup](#panduan-setup)
4. [Struktur Proyek](#struktur-proyek)
5. [Komponen & Widgets](#komponen--widgets)
6. [Models & Data](#models--data)
7. [Navigation](#navigation)
8. [Styling & Theme](#styling--theme)
9. [Development Tips](#development-tips)
10. [Troubleshooting](#troubleshooting)

---

## Overview

**Aplikasi Parenting Digital** adalah aplikasi Flutter yang dirancang untuk membantu orang tua dalam:
- Mendapatkan edukasi parenting profesional
- Berkonsultasi dengan ahli (psikolog, dokter anak)
- Memantau tumbuh kembang anak
- Mengakses video dan artikel edukatif

### Target Users
- Orang tua dengan anak usia 0-10 tahun
- Profesional kesehatan (untuk fitur konsultasi)
- Pendidik dan ahli parenting

---

## Arsitektur

### Arsitektur Umum
```
User Interface (Screens)
         ↓
    Widgets & Components
         ↓
    Business Logic (State Management)
         ↓
    Data Models
         ↓
    Data Sources (API/Local)
```

### Clean Architecture Layers
1. **Presentation Layer**: Screens, Widgets, UI Logic
2. **Business Logic Layer**: State Management, Calculations
3. **Data Layer**: Models, Repositories, Data Sources

---

## Panduan Setup

### Prasyarat
- Flutter SDK 3.9.2+
- Dart SDK 3.9.2+
- IDE: Android Studio, VS Code, atau IntelliJ IDEA

### Instalasi Step-by-Step

1. **Clone Repository**
   ```bash
   git clone <repository-url>
   cd flutter_application_1
   ```

2. **Install Dependencies**
   ```bash
   flutter pub get
   ```

3. **Run Application**
   ```bash
   flutter run
   ```

4. **Build Release (Production)**
   ```bash
   flutter build apk --release
   flutter build ipa --release
   ```

---

## Struktur Proyek

### Direktori Layout
```
lib/
├── main.dart                              # Entry point
├── models/                                # Data models
│   ├── child.dart                         # Model anak
│   ├── article.dart                       # Model artikel
│   ├── video.dart                         # Model video
│   ├── consultation.dart                  # Model konsultasi
│   ├── development_note.dart              # Model catatan
│   └── index.dart                         # Export barrel file
├── screens/                               # Halaman aplikasi
│   ├── home_screen.dart                   # Dashboard
│   ├── age_selection_screen.dart          # Pilih usia
│   ├── articles_screen.dart               # Artikel & detail
│   ├── videos_screen.dart                 # Video & detail
│   ├── consultation_screen.dart           # Konsultasi
│   ├── development_tracking_screen.dart   # Tracking
│   └── index.dart                         # Export barrel file
├── widgets/                               # Reusable UI components
│   ├── category_card.dart                 # Card kategori
│   ├── article_card.dart                  # Card artikel
│   ├── video_card.dart                    # Card video
│   ├── professional_card.dart             # Card profesional
│   ├── section_header.dart                # Header section
│   └── index.dart                         # Export barrel file
├── data/                                  # Data management
│   └── dummy_data.dart                    # Dummy data untuk testing
└── utils/                                 # Utilities
    ├── theme.dart                         # Theme configuration
    └── constants.dart                     # App constants

pubspec.yaml                               # Dependencies
```

---

## Komponen & Widgets

### Reusable Widgets

#### 1. **CategoryCard**
Menampilkan kategori fitur dengan ikon dan badge.

```dart
CategoryCard(
  title: 'Artikel',
  subtitle: 'Edukasi Parenting',
  icon: Icons.article,
  backgroundColor: AppTheme.primaryColor,
  badgeCount: 15,
  onTap: () { /* Handle tap */ },
)
```

#### 2. **ArticleCard**
Menampilkan preview artikel dengan gambar dan metadata.

```dart
ArticleCard(
  article: article,
  onTap: () { /* Navigate to detail */ },
)
```

#### 3. **VideoCard**
Menampilkan thumbnail video dengan durasi dan rating.

```dart
VideoCard(
  video: video,
  onTap: () { /* Navigate to detail */ },
)
```

#### 4. **ProfessionalCard**
Menampilkan profil profesional dengan action buttons.

```dart
ProfessionalCard(
  name: 'dr. Siti Nurhaliza',
  specialty: 'Dokter Anak',
  profileImageUrl: 'url',
  rating: 4.9,
  bio: 'Bio profesi...',
  onChatTap: () { /* Open chat */ },
  onVideoCallTap: () { /* Book video call */ },
)
```

#### 5. **SectionHeader**
Header section dengan judul dan tombol "Lihat Semua".

```dart
SectionHeader(
  title: 'Artikel Terbaru',
  subtitle: 'Konten pilihan untuk Anda',
  onViewAll: () { /* Navigate */ },
)
```

---

## Models & Data

### Model Structure

#### Article Model
```dart
Article(
  id: '1',
  title: 'Judul Artikel',
  description: 'Ringkas artikel',
  content: 'Konten lengkap',
  author: 'Nama Penulis',
  ageCategories: ['0-2', '3-5'],
  category: 'Kesehatan',
  publishedDate: DateTime.now(),
  imageUrl: 'url-image',
  readingTime: 8,
)
```

#### Video Model
```dart
Video(
  id: 'v1',
  title: 'Judul Video',
  description: 'Deskripsi',
  videoUrl: 'url-video',
  thumbnailUrl: 'url-thumbnail',
  instructor: 'Nama Instruktur',
  ageCategories: ['0-2'],
  category: 'Tips Praktis',
  uploadedDate: DateTime.now(),
  duration: 420, // seconds
  rating: 4.8,
)
```

#### DevelopmentNote Model
```dart
DevelopmentNote(
  id: '1',
  childId: 'child-1',
  date: DateTime.now(),
  title: 'Judul Catatan',
  category: 'Fisik',
  description: 'Deskripsi perkembangan',
  height: 65, // cm
  weight: 7200, // grams
  tags: ['milestone', 'motor-kasar'],
  notes: 'Catatan tambahan',
)
```

### Dummy Data
Semua data dummy tersimpan di `data/dummy_data.dart` dengan method:
- `DummyData.getArticles()`
- `DummyData.getVideos()`
- `DummyData.getProfessionals()`
- `DummyData.getSampleChildren()`
- `DummyData.getSampleNotes()`

---

## Navigation

### Navigation Structure
```
Home Screen
├── Age Selection Screen
├── Articles Screen
│   └── Article Detail Screen
├── Videos Screen
│   └── Video Detail Screen
├── Consultation Screen
│   └── Booking Dialog
└── Development Tracking Screen
    └── Add Note Screen
```

### Navigation Methods

**Push Screen Baru:**
```dart
Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => const NewScreen()),
)
```

**Pop Screen:**
```dart
Navigator.pop(context);
Navigator.pop(context, returnValue);
```

**Replace Screen:**
```dart
Navigator.pushReplacement(
  context,
  MaterialPageRoute(builder: (context) => const NewScreen()),
)
```

---

## Styling & Theme

### Theme Configuration (`utils/theme.dart`)

#### Color Palette
```dart
primaryColor: #6366F1      // Indigo
primaryLight: #818CF8      // Light Indigo
primaryDark: #4F46E5       // Dark Indigo
secondaryColor: #10B981    // Emerald
accentColor: #F59E0B       // Amber
backgroundColor: #FAFAFA  // Light Gray
textDark: #1F2937         // Dark Gray
textLight: #6B7280        // Medium Gray
```

#### Menggunakan Theme
```dart
// Menggunakan color
Container(
  color: AppTheme.primaryColor,
  child: Text('Hello', style: TextStyle(color: AppTheme.textDark)),
)

// Menggunakan text style
Text(
  'Title',
  style: Theme.of(context).textTheme.headlineSmall,
)

// Menggunakan button style
ElevatedButton(
  onPressed: () {},
  child: const Text('Button'),
)
```

### Custom Spacing
```dart
// Menggunakan SizedBox
SizedBox(height: 16) // Standard padding

// Menggunakan padding
Padding(
  padding: const EdgeInsets.all(16),
  child: // widget
)
```

---

## Development Tips

### 1. **State Management**
Aplikasi ini menggunakan `StatefulWidget` untuk state lokal. Untuk scaling:
```dart
// Gunakan Provider untuk state management lebih complex
final articleProvider = StateNotifierProvider((ref) {
  return ArticleNotifier();
});
```

### 2. **Error Handling**
```dart
// Image dengan error handling
Image.network(
  url,
  errorBuilder: (context, error, stackTrace) {
    return Container(
      color: AppTheme.backgroundColor,
      child: Icon(Icons.image_not_supported),
    );
  },
)

// Try-catch untuk async operations
try {
  final result = await someAsyncOperation();
} catch (e) {
  print('Error: $e');
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('Terjadi kesalahan: $e')),
  );
}
```

### 3. **Performance Optimization**
```dart
// Gunakan ListView.builder untuk list besar
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) => ItemWidget(items[index]),
)

// Gunakan const constructors
const Text('Static text')

// Avoid rebuilds dengan RepaintBoundary
RepaintBoundary(
  child: ExpensiveWidget(),
)
```

### 4. **Responsive Design**
```dart
// Responsive grid
GridView.count(
  crossAxisCount: MediaQuery.of(context).size.width > 600 ? 3 : 2,
  children: items,
)

// Responsive padding
EdgeInsets.symmetric(
  horizontal: MediaQuery.of(context).size.width * 0.05,
)
```

### 5. **Testing**
```dart
// Unit test
void main() {
  test('Article title should not be empty', () {
    expect(article.title.isNotEmpty, true);
  });
}

// Widget test
testWidgets('Home screen shows features', (tester) async {
  await tester.pumpWidget(const MyApp());
  expect(find.text('Fitur Utama'), findsOneWidget);
});
```

---

## Troubleshooting

### Common Issues & Solutions

#### 1. **"Could not find Engine Dart"**
```bash
flutter clean
flutter pub get
flutter run
```

#### 2. **Image Not Loading**
- Pastikan URL valid
- Check error handling di Image widget
- Gunakan placeholder/shimmer loading

#### 3. **State Not Updating**
```dart
// Pastikan setState dipanggil
setState(() {
  // Update state
});

// Jangan update state di build method
```

#### 4. **Navigation Issues**
- Pastikan routing di register di main.dart
- Check context yang digunakan untuk Navigator
- Gunakan named routes untuk complex navigation

#### 5. **Performance Lag**
- Optimize widget rebuilds
- Gunakan const constructors
- Implement lazy loading untuk large lists
- Profile dengan Flutter DevTools

### Debug Mode
```bash
# Run dalam debug mode
flutter run

# Run dengan debug info
flutter run -v

# Profile performance
flutter run --profile
```

---

## API Integration (Future Development)

### Example Integration Pattern
```dart
// Model dengan JSON serialization
class Article {
  final String id;
  final String title;
  
  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      id: json['id'],
      title: json['title'],
    );
  }
  
  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
  };
}

// API Service
class ArticleService {
  Future<List<Article>> fetchArticles() async {
    final response = await http.get(Uri.parse('api/articles'));
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Article.fromJson(json)).toList();
    }
    throw Exception('Failed to load articles');
  }
}
```

---

## Best Practices

✅ **DO:**
- Gunakan meaningful variable names
- Dokumentasi code yang kompleks
- Pisahkan logic dari UI
- Handle errors dengan proper
- Gunakan const constructors
- Test widgets secara regular

❌ **DON'T:**
- Jangan nested too deep
- Jangan update state di build method
- Jangan ignore warnings/errors
- Jangan hardcode strings
- Jangan gunakan context across navigations
- Jangan oversimplify complex UX

---

## Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Documentation](https://dart.dev/guides)
- [Material Design 3](https://m3.material.io/)
- [State Management Guide](https://flutter.dev/docs/development/data-and-backend/state-mgmt)
- [Testing Widgets](https://flutter.dev/docs/testing/widget-test-intro)

---

**Dokumentasi Terakhir Update: 2024**
**Flutter Version: 3.9.2+**
