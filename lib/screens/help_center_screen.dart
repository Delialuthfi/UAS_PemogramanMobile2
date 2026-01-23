import 'package:flutter/material.dart';
import '../utils/theme.dart';

class HelpCenterScreen extends StatefulWidget {
  const HelpCenterScreen({super.key});

  @override
  State<HelpCenterScreen> createState() => _HelpCenterScreenState();
}

class _HelpCenterScreenState extends State<HelpCenterScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'all';

  final List<Map<String, dynamic>> _faqCategories = [
    {'id': 'all', 'name': 'Semua', 'icon': Icons.apps_rounded},
    {'id': 'account', 'name': 'Akun', 'icon': Icons.person_rounded},
    {'id': 'content', 'name': 'Konten', 'icon': Icons.article_rounded},
    {'id': 'children', 'name': 'Anak', 'icon': Icons.child_care_rounded},
    {'id': 'payment', 'name': 'Pembayaran', 'icon': Icons.payment_rounded},
  ];

  final List<Map<String, dynamic>> _faqs = [
    {
      'category': 'account',
      'question': 'Bagaimana cara mengubah kata sandi?',
      'answer':
          'Anda dapat mengubah kata sandi melalui menu Profil > Keamanan Akun > Ubah Kata Sandi. Masukkan kata sandi lama, kemudian kata sandi baru yang ingin digunakan.',
    },
    {
      'category': 'account',
      'question':
          'Apakah saya bisa menggunakan email yang sama untuk mendaftar ulang?',
      'answer':
          'Tidak, setiap email hanya dapat digunakan untuk satu akun. Jika Anda lupa kata sandi, gunakan fitur "Lupa Kata Sandi" untuk reset.',
    },
    {
      'category': 'children',
      'question': 'Bagaimana cara menambahkan data anak?',
      'answer':
          'Buka menu Profil > Data Keluarga > Tambah Anak. Isi informasi seperti nama, tanggal lahir, dan jenis kelamin anak Anda.',
    },
    {
      'category': 'children',
      'question': 'Berapa maksimal anak yang bisa didaftarkan?',
      'answer':
          'Anda dapat mendaftarkan hingga 5 anak dalam satu akun secara gratis. Untuk menambah lebih banyak, silakan upgrade ke paket premium.',
    },
    {
      'category': 'content',
      'question': 'Apakah artikel dan video bisa diakses offline?',
      'answer':
          'Saat ini fitur offline belum tersedia. Namun, kami sedang mengembangkan fitur ini untuk update mendatang.',
    },
    {
      'category': 'content',
      'question': 'Bagaimana cara menyimpan artikel favorit?',
      'answer':
          'Tekan ikon bookmark di pojok kanan atas artikel untuk menyimpannya. Artikel tersimpan dapat diakses melalui menu Favorit.',
    },
    {
      'category': 'payment',
      'question': 'Metode pembayaran apa saja yang tersedia?',
      'answer':
          'Kami menerima pembayaran melalui transfer bank, kartu kredit/debit, e-wallet (GoPay, OVO, Dana), dan virtual account.',
    },
    {
      'category': 'payment',
      'question': 'Bagaimana cara membatalkan langganan?',
      'answer':
          'Buka menu Profil > Langganan > Batalkan Langganan. Langganan akan tetap aktif hingga periode berakhir.',
    },
  ];

  List<Map<String, dynamic>> get _filteredFaqs {
    return _faqs.where((faq) {
      final matchCategory =
          _selectedCategory == 'all' || faq['category'] == _selectedCategory;
      final matchSearch =
          _searchController.text.isEmpty ||
          faq['question'].toLowerCase().contains(
            _searchController.text.toLowerCase(),
          ) ||
          faq['answer'].toLowerCase().contains(
            _searchController.text.toLowerCase(),
          );
      return matchCategory && matchSearch;
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Pusat Bantuan'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Header with Search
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
                const Text(
                  'Apa yang bisa kami bantu?',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (v) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: 'Cari pertanyaan...',
                      hintStyle: const TextStyle(color: AppTheme.textLighter),
                      prefixIcon: const Icon(
                        Icons.search_rounded,
                        color: AppTheme.primaryColor,
                      ),
                      suffixIcon: _searchController.text.isNotEmpty
                          ? IconButton(
                              icon: const Icon(
                                Icons.clear_rounded,
                                color: AppTheme.textLighter,
                              ),
                              onPressed: () {
                                _searchController.clear();
                                setState(() {});
                              },
                            )
                          : null,
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Category Chips
          Container(
            height: 50,
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _faqCategories.length,
              itemBuilder: (context, index) {
                final category = _faqCategories[index];
                final isSelected = _selectedCategory == category['id'];
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    selected: isSelected,
                    label: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          category['icon'],
                          size: 16,
                          color: isSelected ? Colors.white : AppTheme.textLight,
                        ),
                        const SizedBox(width: 6),
                        Text(category['name']),
                      ],
                    ),
                    onSelected: (v) =>
                        setState(() => _selectedCategory = category['id']),
                    selectedColor: AppTheme.primaryColor,
                    backgroundColor: Colors.white,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : AppTheme.textDark,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.normal,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(
                        color: isSelected
                            ? AppTheme.primaryColor
                            : AppTheme.borderColor,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // FAQ List
          Expanded(
            child: _filteredFaqs.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.search_off_rounded,
                          size: 64,
                          color: AppTheme.textLighter,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Tidak ada hasil ditemukan',
                          style: TextStyle(
                            fontSize: 16,
                            color: AppTheme.textLight,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _filteredFaqs.length,
                    itemBuilder: (context, index) {
                      return _buildFaqItem(_filteredFaqs[index]);
                    },
                  ),
          ),

          // Contact Support
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: Column(
              children: [
                const Text(
                  'Masih butuh bantuan?',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textDark,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _buildContactButton(
                        icon: Icons.chat_rounded,
                        label: 'Live Chat',
                        color: const Color(0xFF10B981),
                        onTap: () => _showContactSheet('Live Chat'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildContactButton(
                        icon: Icons.email_rounded,
                        label: 'Email',
                        color: const Color(0xFF3B82F6),
                        onTap: () => _showContactSheet('Email'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildContactButton(
                        icon: Icons.phone_rounded,
                        label: 'Telepon',
                        color: const Color(0xFFF59E0B),
                        onTap: () => _showContactSheet('Telepon'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFaqItem(Map<String, dynamic> faq) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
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
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          childrenPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          leading: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.help_outline_rounded,
              color: AppTheme.primaryColor,
              size: 22,
            ),
          ),
          title: Text(
            faq['question'],
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppTheme.textDark,
            ),
          ),
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.backgroundColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.info_outline_rounded,
                    color: AppTheme.primaryColor,
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      faq['answer'],
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppTheme.textLight,
                        height: 1.6,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Text(
                  'Apakah ini membantu?',
                  style: TextStyle(fontSize: 12, color: AppTheme.textLight),
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Terima kasih atas feedback Anda!'),
                      ),
                    );
                  },
                  icon: const Icon(Icons.thumb_up_outlined, size: 16),
                  label: const Text('Ya'),
                  style: TextButton.styleFrom(
                    foregroundColor: AppTheme.successColor,
                  ),
                ),
                TextButton.icon(
                  onPressed: () => _showFeedbackDialog(),
                  icon: const Icon(Icons.thumb_down_outlined, size: 16),
                  label: const Text('Tidak'),
                  style: TextButton.styleFrom(
                    foregroundColor: AppTheme.textLight,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showContactSheet(String method) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppTheme.borderColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),
            Icon(
              method == 'Live Chat'
                  ? Icons.chat_rounded
                  : method == 'Email'
                  ? Icons.email_rounded
                  : Icons.phone_rounded,
              size: 48,
              color: AppTheme.primaryColor,
            ),
            const SizedBox(height: 16),
            Text(
              'Hubungi via $method',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              method == 'Live Chat'
                  ? 'Tim kami tersedia 24/7 untuk membantu Anda'
                  : method == 'Email'
                  ? 'support@parentingdigital.id'
                  : '0800-123-4567 (Gratis)',
              style: const TextStyle(color: AppTheme.textLight),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Menghubungkan ke $method...'),
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text('Mulai $method'),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  void _showFeedbackDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Berikan Feedback'),
        content: const TextField(
          maxLines: 3,
          decoration: InputDecoration(
            hintText: 'Apa yang bisa kami perbaiki?',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Terima kasih atas feedback Anda!'),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
              foregroundColor: Colors.white,
            ),
            child: const Text('Kirim'),
          ),
        ],
      ),
    );
  }
}
