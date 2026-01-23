import 'package:flutter/material.dart';
import '../utils/theme.dart';
import '../utils/constants.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Kebijakan Privasi'),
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
                      Icons.policy_rounded,
                      size: 40,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Kebijakan Privasi',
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
                      color: AppTheme.infoColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppTheme.infoColor.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.info_outline_rounded,
                          color: AppTheme.infoColor,
                          size: 24,
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Text(
                            'Privasi Anda penting bagi kami. Kebijakan ini menjelaskan bagaimana ${AppConstants.appName} mengumpulkan, menggunakan, dan melindungi informasi Anda.',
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
                    title: 'Informasi yang Kami Kumpulkan',
                    icon: Icons.folder_rounded,
                    content: '''
Kami mengumpulkan informasi berikut:

• **Informasi Pribadi**: Nama, email, nomor telepon yang Anda berikan saat mendaftar.

• **Data Anak**: Nama, tanggal lahir, dan informasi perkembangan anak yang Anda masukkan.

• **Data Penggunaan**: Interaksi dengan aplikasi, artikel yang dibaca, video yang ditonton.

• **Informasi Perangkat**: Tipe perangkat, sistem operasi, dan identifier unik.''',
                  ),
                  const SizedBox(height: 20),

                  _buildSection(
                    number: '2',
                    title: 'Penggunaan Informasi',
                    icon: Icons.settings_applications_rounded,
                    content: '''
Informasi yang kami kumpulkan digunakan untuk:

• Menyediakan layanan dan fitur aplikasi
• Personalisasi konten sesuai usia anak
• Mengirim notifikasi dan pengingat perkembangan
• Meningkatkan kualitas layanan
• Analisis dan penelitian (data anonim)
• Komunikasi terkait akun dan layanan''',
                  ),
                  const SizedBox(height: 20),

                  _buildSection(
                    number: '3',
                    title: 'Perlindungan Data',
                    icon: Icons.shield_rounded,
                    content: '''
Kami melindungi data Anda dengan:

• Enkripsi SSL/TLS untuk transfer data
• Penyimpanan data terenkripsi
• Akses terbatas hanya untuk personel berwenang
• Audit keamanan berkala
• Kebijakan kata sandi yang ketat
• Monitoring keamanan 24/7''',
                  ),
                  const SizedBox(height: 20),

                  _buildSection(
                    number: '4',
                    title: 'Berbagi Informasi',
                    icon: Icons.share_rounded,
                    content: '''
Kami TIDAK menjual data pribadi Anda. Informasi hanya dibagikan:

• Dengan persetujuan eksplisit Anda
• Kepada penyedia layanan terpercaya (hosting, analytics)
• Jika diwajibkan oleh hukum
• Untuk melindungi hak dan keamanan''',
                  ),
                  const SizedBox(height: 20),

                  _buildSection(
                    number: '5',
                    title: 'Hak Pengguna',
                    icon: Icons.gavel_rounded,
                    content: '''
Anda memiliki hak untuk:

• Mengakses data pribadi Anda
• Memperbarui atau memperbaiki data
• Menghapus akun dan data
• Menarik persetujuan
• Mengunduh salinan data Anda
• Mengajukan keluhan ke otoritas terkait''',
                  ),
                  const SizedBox(height: 20),

                  _buildSection(
                    number: '6',
                    title: 'Cookie & Teknologi Pelacakan',
                    icon: Icons.cookie_rounded,
                    content: '''
Kami menggunakan teknologi pelacakan untuk:

• Menyimpan preferensi pengguna
• Menganalisis penggunaan aplikasi
• Meningkatkan performa aplikasi

Anda dapat mengelola preferensi cookie melalui pengaturan browser.''',
                  ),
                  const SizedBox(height: 20),

                  _buildSection(
                    number: '7',
                    title: 'Perlindungan Anak',
                    icon: Icons.child_care_rounded,
                    content: '''
Kami berkomitmen melindungi privasi anak-anak:

• Tidak mengumpulkan data dari anak secara langsung
• Data anak hanya diinput oleh orang tua/wali
• Konten disesuaikan untuk keamanan anak
• Mematuhi regulasi perlindungan anak''',
                  ),
                  const SizedBox(height: 20),

                  _buildSection(
                    number: '8',
                    title: 'Perubahan Kebijakan',
                    icon: Icons.update_rounded,
                    content: '''
Kami dapat memperbarui kebijakan ini dari waktu ke waktu. Perubahan signifikan akan diberitahukan melalui:

• Notifikasi dalam aplikasi
• Email ke alamat terdaftar
• Banner di halaman utama''',
                  ),
                  const SizedBox(height: 24),

                  // Contact Section
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 20,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: AppTheme.primaryColor.withValues(
                                  alpha: 0.1,
                                ),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(
                                Icons.contact_mail_rounded,
                                color: AppTheme.primaryColor,
                                size: 22,
                              ),
                            ),
                            const SizedBox(width: 14),
                            const Text(
                              'Hubungi Kami',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.textDark,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Jika Anda memiliki pertanyaan tentang kebijakan privasi ini, silakan hubungi:',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppTheme.textLight,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 12),
                        _buildContactInfo(
                          Icons.email_rounded,
                          'privacy@parentingdigital.id',
                        ),
                        const SizedBox(height: 8),
                        _buildContactInfo(Icons.phone_rounded, '0800-123-4567'),
                        const SizedBox(height: 8),
                        _buildContactInfo(
                          Icons.location_on_rounded,
                          'Jakarta, Indonesia',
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
                        'Saya Mengerti',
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
    required IconData icon,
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
                  color: AppTheme.primaryColor,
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
              Icon(icon, color: AppTheme.primaryColor, size: 22),
              const SizedBox(width: 10),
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

  Widget _buildContactInfo(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: AppTheme.primaryColor, size: 18),
        const SizedBox(width: 12),
        Text(
          text,
          style: const TextStyle(fontSize: 14, color: AppTheme.textDark),
        ),
      ],
    );
  }
}
