import 'package:flutter/material.dart';
import '../utils/theme.dart';
import '../utils/constants.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Syarat & Ketentuan'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppTheme.primaryColor, AppTheme.primaryDark],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.description_rounded,
                      size: 40,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Syarat & Ketentuan',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Terakhir diperbarui: 1 Januari 2026',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.9),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Introduction
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppTheme.primaryColor.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.gavel_rounded,
                          color: AppTheme.primaryColor,
                          size: 24,
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Text(
                            'Dengan menggunakan aplikasi ${AppConstants.appName}, Anda menyetujui syarat dan ketentuan berikut. Harap baca dengan seksama.',
                            style: const TextStyle(
                              fontSize: 14,
                              color: AppTheme.textDark,
                              height: 1.6,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  _buildSection(
                    number: '1',
                    title: 'Penerimaan Ketentuan',
                    content:
                        '''
Dengan mengakses atau menggunakan aplikasi ${AppConstants.appName}, Anda menyatakan:

• Telah membaca dan memahami syarat ini
• Berusia minimal 18 tahun atau memiliki persetujuan orang tua
• Setuju untuk terikat dengan ketentuan ini
• Memiliki kapasitas hukum untuk menyetujui ketentuan''',
                  ),
                  const SizedBox(height: 16),

                  _buildSection(
                    number: '2',
                    title: 'Deskripsi Layanan',
                    content:
                        '''
${AppConstants.appName} menyediakan:

• Konten edukasi parenting (artikel & video)
• Pemantauan tumbuh kembang anak
• Konsultasi dengan profesional
• Tips dan panduan pengasuhan
• Fitur komunitas dan diskusi

Layanan dapat berubah sewaktu-waktu tanpa pemberitahuan.''',
                  ),
                  const SizedBox(height: 16),

                  _buildSection(
                    number: '3',
                    title: 'Akun Pengguna',
                    content: '''
Mengenai akun Anda:

• Anda bertanggung jawab atas keamanan akun
• Informasi yang diberikan harus akurat
• Satu akun per pengguna
• Dilarang membagikan akses akun
• Laporkan segera jika terjadi penyalahgunaan''',
                  ),
                  const SizedBox(height: 16),

                  _buildSection(
                    number: '4',
                    title: 'Penggunaan yang Dilarang',
                    content: '''
Anda dilarang untuk:

• Menggunakan layanan untuk tujuan ilegal
• Menyebarkan konten berbahaya atau menyesatkan
• Melanggar hak kekayaan intelektual
• Mengakses sistem secara tidak sah
• Mengganggu atau merusak layanan
• Menyalahgunakan fitur konsultasi
• Membuat akun palsu atau menipu''',
                  ),
                  const SizedBox(height: 16),

                  _buildSection(
                    number: '5',
                    title: 'Konten Pengguna',
                    content: '''
Terkait konten yang Anda buat:

• Anda memiliki hak atas konten Anda
• Anda memberi kami lisensi untuk menampilkan konten
• Konten tidak boleh melanggar hukum
• Kami berhak menghapus konten yang melanggar
• Anda bertanggung jawab atas konten yang dibuat''',
                  ),
                  const SizedBox(height: 16),

                  _buildSection(
                    number: '6',
                    title: 'Hak Kekayaan Intelektual',
                    content: '''
Hak cipta dan kepemilikan:

• Semua konten dilindungi hak cipta
• Logo dan merek dagang adalah milik kami
• Dilarang menyalin tanpa izin
• Penggunaan hanya untuk keperluan pribadi
• Pelanggaran dapat dituntut secara hukum''',
                  ),
                  const SizedBox(height: 16),

                  _buildSection(
                    number: '7',
                    title: 'Disclaimer Medis',
                    content: '''
PENTING untuk dipahami:

• Konten BUKAN pengganti nasihat medis profesional
• Konsultasi di aplikasi bersifat informatif
• Selalu konsultasikan masalah kesehatan ke dokter
• Kami tidak bertanggung jawab atas keputusan medis
• Dalam keadaan darurat, hubungi layanan kesehatan''',
                  ),
                  const SizedBox(height: 16),

                  _buildSection(
                    number: '8',
                    title: 'Pembatasan Tanggung Jawab',
                    content: '''
Kami tidak bertanggung jawab atas:

• Kerusakan langsung atau tidak langsung
• Kehilangan data atau keuntungan
• Gangguan layanan
• Tindakan pihak ketiga
• Force majeure atau keadaan di luar kendali''',
                  ),
                  const SizedBox(height: 16),

                  _buildSection(
                    number: '9',
                    title: 'Pemutusan Layanan',
                    content: '''
Akun dapat dihentikan jika:

• Melanggar syarat dan ketentuan
• Aktivitas mencurigakan terdeteksi
• Permintaan pengguna sendiri
• Alasan operasional atau hukum

Data dapat dihapus setelah pemutusan.''',
                  ),
                  const SizedBox(height: 16),

                  _buildSection(
                    number: '10',
                    title: 'Perubahan Ketentuan',
                    content: '''
Mengenai perubahan syarat:

• Kami dapat mengubah ketentuan kapan saja
• Perubahan akan diberitahukan
• Penggunaan berkelanjutan berarti persetujuan
• Versi terbaru selalu tersedia di aplikasi''',
                  ),
                  const SizedBox(height: 16),

                  _buildSection(
                    number: '11',
                    title: 'Hukum yang Berlaku',
                    content: '''
Ketentuan hukum:

• Tunduk pada hukum Republik Indonesia
• Sengketa diselesaikan melalui musyawarah
• Jika gagal, melalui pengadilan yang berwenang
• Yurisdiksi: Jakarta, Indonesia''',
                  ),
                  const SizedBox(height: 24),

                  // Agreement Confirmation
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppTheme.successColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppTheme.successColor.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.check_circle_rounded,
                          color: AppTheme.successColor,
                          size: 28,
                        ),
                        const SizedBox(width: 14),
                        const Expanded(
                          child: Text(
                            'Dengan menggunakan aplikasi ini, Anda menyatakan telah membaca, memahami, dan menyetujui semua syarat dan ketentuan di atas.',
                            style: TextStyle(
                              fontSize: 13,
                              color: AppTheme.textDark,
                              height: 1.6,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Accept Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Saya Setuju',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({
    required String number,
    required String title,
    required String content,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppTheme.primaryColor, AppTheme.primaryDark],
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: Text(
                  number,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textDark,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            content,
            style: const TextStyle(
              fontSize: 13,
              color: AppTheme.textLight,
              height: 1.7,
            ),
          ),
        ],
      ),
    );
  }
}
