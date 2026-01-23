import 'package:flutter/material.dart';
import '../utils/theme.dart';

class AppearanceSettingsScreen extends StatefulWidget {
  const AppearanceSettingsScreen({super.key});

  @override
  State<AppearanceSettingsScreen> createState() =>
      _AppearanceSettingsScreenState();
}

class _AppearanceSettingsScreenState extends State<AppearanceSettingsScreen> {
  String _selectedTheme = 'light';
  String _selectedFontSize = 'medium';
  String _selectedLanguage = 'Indonesia';
  bool _reduceAnimations = false;
  bool _highContrast = false;

  final List<Map<String, dynamic>> _themes = [
    {
      'id': 'light',
      'name': 'Terang',
      'icon': Icons.wb_sunny_rounded,
      'colors': [Colors.white, const Color(0xFFF8FAFC)],
    },
    {
      'id': 'dark',
      'name': 'Gelap',
      'icon': Icons.nightlight_rounded,
      'colors': [const Color(0xFF1F2937), const Color(0xFF111827)],
    },
    {
      'id': 'system',
      'name': 'Sistem',
      'icon': Icons.settings_suggest_rounded,
      'colors': [Colors.white, const Color(0xFF1F2937)],
    },
  ];

  final List<Map<String, dynamic>> _fontSizes = [
    {'id': 'small', 'name': 'Kecil', 'scale': 0.85},
    {'id': 'medium', 'name': 'Sedang', 'scale': 1.0},
    {'id': 'large', 'name': 'Besar', 'scale': 1.15},
    {'id': 'xlarge', 'name': 'Sangat Besar', 'scale': 1.3},
  ];

  final List<Map<String, dynamic>> _languages = [
    {'code': 'Indonesia', 'flag': '🇮🇩', 'name': 'Bahasa Indonesia'},
    {'code': 'English', 'flag': '🇺🇸', 'name': 'English'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Tampilan'),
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
                      Icons.palette_rounded,
                      size: 40,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Personalisasi Tampilan',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Sesuaikan tampilan aplikasi sesuai keinginan',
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
                  // Theme Selection
                  _buildSectionCard(
                    title: 'Tema Aplikasi',
                    icon: Icons.dark_mode_rounded,
                    iconColor: const Color(0xFF8B5CF6),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                      child: Row(
                        children: _themes.map((theme) {
                          return Expanded(child: _buildThemeOption(theme));
                        }).toList(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Font Size
                  _buildSectionCard(
                    title: 'Ukuran Teks',
                    icon: Icons.format_size_rounded,
                    iconColor: const Color(0xFFF59E0B),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                      child: Column(
                        children: [
                          // Preview Text
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            margin: const EdgeInsets.only(bottom: 16),
                            decoration: BoxDecoration(
                              color: AppTheme.backgroundColor,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Contoh Judul',
                                  style: TextStyle(
                                    fontSize: 16 * _getFontScale(),
                                    fontWeight: FontWeight.bold,
                                    color: AppTheme.textDark,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Ini adalah contoh teks untuk melihat ukuran font yang dipilih.',
                                  style: TextStyle(
                                    fontSize: 14 * _getFontScale(),
                                    color: AppTheme.textLight,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Font Size Options
                          Row(
                            children: _fontSizes.map((size) {
                              return Expanded(
                                child: _buildFontSizeOption(size),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Language
                  _buildSectionCard(
                    title: 'Bahasa',
                    icon: Icons.language_rounded,
                    iconColor: const Color(0xFF10B981),
                    child: Column(
                      children: _languages.map((lang) {
                        return _buildLanguageOption(lang);
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Accessibility
                  _buildSectionCard(
                    title: 'Aksesibilitas',
                    icon: Icons.accessibility_new_rounded,
                    iconColor: const Color(0xFF3B82F6),
                    child: Column(
                      children: [
                        _buildSwitchItem(
                          icon: Icons.animation_rounded,
                          title: 'Kurangi Animasi',
                          subtitle: 'Minimalkan efek animasi',
                          value: _reduceAnimations,
                          onChanged: (v) =>
                              setState(() => _reduceAnimations = v),
                        ),
                        const Divider(height: 1),
                        _buildSwitchItem(
                          icon: Icons.contrast_rounded,
                          title: 'Kontras Tinggi',
                          subtitle: 'Tingkatkan keterbacaan',
                          value: _highContrast,
                          onChanged: (v) => setState(() => _highContrast = v),
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Color Accents
                  _buildSectionCard(
                    title: 'Warna Aksen',
                    icon: Icons.color_lens_rounded,
                    iconColor: const Color(0xFFEC4899),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Pilih warna utama aplikasi',
                            style: TextStyle(
                              fontSize: 13,
                              color: AppTheme.textLight,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: [
                              _buildColorOption(
                                const Color(0xFF6366F1),
                                true,
                              ), // Indigo (current)
                              _buildColorOption(
                                const Color(0xFF10B981),
                                false,
                              ), // Green
                              _buildColorOption(
                                const Color(0xFF3B82F6),
                                false,
                              ), // Blue
                              _buildColorOption(
                                const Color(0xFFF59E0B),
                                false,
                              ), // Amber
                              _buildColorOption(
                                const Color(0xFFEC4899),
                                false,
                              ), // Pink
                              _buildColorOption(
                                const Color(0xFF8B5CF6),
                                false,
                              ), // Purple
                              _buildColorOption(
                                const Color(0xFFEF4444),
                                false,
                              ), // Red
                              _buildColorOption(
                                const Color(0xFF14B8A6),
                                false,
                              ), // Teal
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Reset Button
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: _resetToDefaults,
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('Kembalikan ke Pengaturan Awal'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppTheme.textDark,
                        side: const BorderSide(color: AppTheme.borderColor),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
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

  double _getFontScale() {
    switch (_selectedFontSize) {
      case 'small':
        return 0.85;
      case 'large':
        return 1.15;
      case 'xlarge':
        return 1.3;
      default:
        return 1.0;
    }
  }

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required Color iconColor,
    required Widget child,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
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
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: iconColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: iconColor, size: 22),
                ),
                const SizedBox(width: 14),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textDark,
                  ),
                ),
              ],
            ),
          ),
          child,
        ],
      ),
    );
  }

  Widget _buildThemeOption(Map<String, dynamic> theme) {
    final isSelected = _selectedTheme == theme['id'];
    return GestureDetector(
      onTap: () => setState(() => _selectedTheme = theme['id']),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppTheme.primaryColor : AppTheme.borderColor,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: theme['colors'],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppTheme.borderColor),
              ),
              child: Icon(
                theme['icon'],
                color: theme['id'] == 'dark' ? Colors.white : AppTheme.textDark,
                size: 24,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              theme['name'],
              style: TextStyle(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected ? AppTheme.primaryColor : AppTheme.textLight,
              ),
            ),
            if (isSelected) ...[
              const SizedBox(height: 4),
              const Icon(
                Icons.check_circle_rounded,
                color: AppTheme.primaryColor,
                size: 16,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildFontSizeOption(Map<String, dynamic> size) {
    final isSelected = _selectedFontSize == size['id'];
    return GestureDetector(
      onTap: () => setState(() => _selectedFontSize = size['id']),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? AppTheme.primaryColor.withValues(alpha: 0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? AppTheme.primaryColor : AppTheme.borderColor,
          ),
        ),
        child: Column(
          children: [
            Text(
              'Aa',
              style: TextStyle(
                fontSize: 14 * (size['scale'] as double),
                fontWeight: FontWeight.bold,
                color: isSelected ? AppTheme.primaryColor : AppTheme.textLight,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              size['name'],
              style: TextStyle(
                fontSize: 10,
                color: isSelected ? AppTheme.primaryColor : AppTheme.textLight,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageOption(Map<String, dynamic> lang) {
    final isSelected = _selectedLanguage == lang['code'];
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => setState(() => _selectedLanguage = lang['code']),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          child: Row(
            children: [
              Text(lang['flag'], style: const TextStyle(fontSize: 24)),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  lang['name'],
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: isSelected
                        ? FontWeight.w600
                        : FontWeight.normal,
                    color: isSelected
                        ? AppTheme.primaryColor
                        : AppTheme.textDark,
                  ),
                ),
              ),
              if (isSelected)
                const Icon(
                  Icons.check_circle_rounded,
                  color: AppTheme.primaryColor,
                  size: 22,
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSwitchItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppTheme.primaryColor, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textDark,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.textLight,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: AppTheme.primaryColor,
          ),
        ],
      ),
    );
  }

  Widget _buildColorOption(Color color, bool isSelected) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text(
              'Warna aksen akan berubah setelah restart aplikasi',
            ),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
      },
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected ? AppTheme.textDark : Colors.transparent,
            width: 3,
          ),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.4),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: isSelected
            ? const Icon(Icons.check_rounded, color: Colors.white, size: 20)
            : null,
      ),
    );
  }

  void _resetToDefaults() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Reset Pengaturan?'),
        content: const Text(
          'Semua pengaturan tampilan akan dikembalikan ke nilai awal.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _selectedTheme = 'light';
                _selectedFontSize = 'medium';
                _selectedLanguage = 'Indonesia';
                _reduceAnimations = false;
                _highContrast = false;
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Row(
                    children: [
                      Icon(Icons.check_circle_rounded, color: Colors.white),
                      SizedBox(width: 12),
                      Text('Pengaturan berhasil direset'),
                    ],
                  ),
                  backgroundColor: AppTheme.successColor,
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
            ),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }
}
