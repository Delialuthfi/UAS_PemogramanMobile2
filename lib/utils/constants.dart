// App Constants
class AppConstants {
  // App Info
  static const String appName = 'Parenting Digital';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'Platform edukasi, pendampingan, dan pemantauan tumbuh kembang anak';

  // Default Values
  static const int defaultReadingTime = 5;
  static const int defaultVideoDuration = 600; // 10 minutes
  static const double defaultRating = 4.5;

  // Age Categories
  static const Map<int, String> ageCategories = {
    0: '0-2 Tahun',
    1: '3-5 Tahun',
    2: '6-10 Tahun',
  };

  // Article Categories
  static const List<String> articleCategories = [
    'Kesehatan',
    'Perkembangan',
    'Emosi',
    'Parenting Positif',
    'Stimulasi',
    'Mindful',
  ];

  // Development Categories
  static const List<String> developmentCategories = [
    'Fisik',
    'Emosi',
    'Sosial',
    'Kognitif',
    'Bahasa',
  ];

  // Consultation Types
  static const List<String> consultationTypes = [
    'Chat',
    'Video Call',
  ];

  // Professional Specialties
  static const List<String> professionalSpecialties = [
    'Psikolog Anak',
    'Dokter Anak',
    'Nutrisionis',
    'Terapis Wicara',
  ];

  // UI Padding
  static const double paddingXS = 4.0;
  static const double paddingS = 8.0;
  static const double paddingM = 16.0;
  static const double paddingL = 24.0;
  static const double paddingXL = 32.0;

  // Border Radius
  static const double radiusS = 4.0;
  static const double radiusM = 8.0;
  static const double radiusL = 12.0;
  static const double radiusXL = 16.0;

  // Icon Sizes
  static const double iconS = 16.0;
  static const double iconM = 24.0;
  static const double iconL = 32.0;
  static const double iconXL = 48.0;

  // Font Sizes
  static const double fontXS = 11.0;
  static const double fontS = 12.0;
  static const double fontM = 14.0;
  static const double fontL = 16.0;
  static const double fontXL = 18.0;
  static const double font2XL = 20.0;
  static const double font3XL = 24.0;

  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
}

// String Constants
class AppStrings {
  // General
  static const String appTitle = 'Parenting Digital';
  static const String loading = 'Memuat...';
  static const String error = 'Terjadi kesalahan';
  static const String success = 'Berhasil';
  static const String cancel = 'Batal';
  static const String save = 'Simpan';
  static const String delete = 'Hapus';
  static const String edit = 'Edit';
  static const String add = 'Tambah';

  // Home Screen
  static const String homeTitle = 'Halo, Orang Tua!';
  static const String homeSubtitle = 'Selamat datang di aplikasi parenting digital Anda';
  static const String selectAgeHint = 'Pilih usia anak untuk konten yang dipersonalisasi';
  static const String mainFeatures = 'Fitur Utama';

  // Age Selection
  static const String selectChildAge = 'Pilih Usia Anak';
  static const String ageSelectionHint = 'Konten akan disesuaikan berdasarkan tahap perkembangan anak Anda';

  // Articles
  static const String articlesTitle = 'Artikel Edukasi';
  static const String filterAge = 'Filter Usia';
  static const String filterCategory = 'Filter Kategori';
  static const String viewAllArticles = 'Lihat Semua';
  static const String readingTime = 'min baca';
  static const String articlesFound = 'artikel ditemukan';

  // Videos
  static const String videosTitle = 'Video Parenting';
  static const String videosFound = 'video ditemukan';

  // Consultation
  static const String consultationTitle = 'Konsultasi Profesional';
  static const String availableProfessionals = 'Tersedia';
  static const String consultationHistory = 'Riwayat';
  static const String bookConsultation = 'Pesan Konsultasi';
  static const String selectDate = 'Pilih tanggal:';
  static const String selectTime = 'Pilih waktu:';
  static const String noPreviousConsultations = 'Belum ada konsultasi';

  // Development Tracking
  static const String trackingTitle = 'Catatan Perkembangan Anak';
  static const String addNote = 'Tambah Catatan Perkembangan';
  static const String noNotes = 'Belum ada catatan';
  static const String startTracking = 'Mulai catat perkembangan anak Anda sekarang';
  static const String noteTitle = 'Judul Catatan';
  static const String noteCategory = 'Kategori';
  static const String noteDescription = 'Deskripsi';
  static const String measurements = 'Pengukuran';
  static const String height = 'Tinggi (cm)';
  static const String weight = 'Berat (kg)';
  static const String additionalNotes = 'Catatan Tambahan (Opsional)';
}
