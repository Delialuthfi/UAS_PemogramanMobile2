import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/theme.dart';
import '../utils/auth_service.dart';
import '../utils/constants.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  bool isEditing = false;
  bool isSaving = false;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    final user = context.read<AuthService>().currentUser;
    nameController = TextEditingController(text: user?.name ?? '');
    emailController = TextEditingController(text: user?.email ?? '');
    phoneController = TextEditingController(text: user?.phoneNumber ?? '');

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _saveProfile() async {
    if (nameController.text.isEmpty || phoneController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Row(
            children: [
              Icon(Icons.warning_amber_rounded, color: Colors.white),
              SizedBox(width: 12),
              Text('Harap isi semua field'),
            ],
          ),
          backgroundColor: AppTheme.warningColor,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
      return;
    }

    setState(() => isSaving = true);

    final success = await context.read<AuthService>().updateProfile(
      name: nameController.text,
      phoneNumber: phoneController.text,
    );

    setState(() => isSaving = false);

    if (success) {
      setState(() => isEditing = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Row(
              children: [
                Icon(Icons.check_circle_rounded, color: Colors.white),
                SizedBox(width: 12),
                Text('Profil berhasil diperbarui'),
              ],
            ),
            backgroundColor: AppTheme.successColor,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Row(
              children: [
                Icon(Icons.error_rounded, color: Colors.white),
                SizedBox(width: 12),
                Text('Gagal memperbarui profil'),
              ],
            ),
            backgroundColor: AppTheme.warningColor,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
      }
    }
  }

  void _logout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme.warningColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.logout_rounded,
                color: AppTheme.warningColor,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            const Text('Keluar Akun'),
          ],
        ),
        content: const Text(
          'Apakah Anda yakin ingin keluar dari akun ini?',
          style: TextStyle(color: AppTheme.textLight, height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            child: const Text(
              'Batal',
              style: TextStyle(color: AppTheme.textLight),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              context.read<AuthService>().logout();
              Navigator.pushReplacementNamed(context, '/login');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.warningColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text('Ya, Keluar'),
          ),
        ],
      ),
    );
  }

  void _showComingSoon(BuildContext context, String feature) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.all(24),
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
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.construction_rounded,
                size: 48,
                color: AppTheme.primaryColor,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              feature,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Fitur ini akan segera hadir!\nTunggu update selanjutnya.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppTheme.textLight, height: 1.5),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Mengerti'),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppTheme.primaryColor, AppTheme.primaryLight],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primaryColor.withValues(alpha: 0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.child_care_rounded,
                  size: 48,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                AppConstants.appName,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textDark,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Versi ${AppConstants.appVersion}',
                  style: const TextStyle(
                    color: AppTheme.primaryColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                AppConstants.appDescription,
                textAlign: TextAlign.center,
                style: TextStyle(color: AppTheme.textLight, height: 1.6),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.backgroundColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    _buildAboutInfoRow(Icons.code_rounded, 'Flutter Framework'),
                    const SizedBox(height: 10),
                    _buildAboutInfoRow(
                      Icons.school_rounded,
                      'UAS Mobile Development',
                    ),
                    const SizedBox(height: 10),
                    _buildAboutInfoRow(
                      Icons.copyright_rounded,
                      '© 2026 Parenting Digital',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Tutup'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAboutInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppTheme.primaryColor),
        const SizedBox(width: 12),
        Text(
          text,
          style: const TextStyle(color: AppTheme.textDark, fontSize: 13),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: Consumer<AuthService>(
        builder: (context, authService, _) {
          final user = authService.currentUser;

          if (user == null) {
            return const Center(child: Text('User tidak ditemukan'));
          }

          return FadeTransition(
            opacity: _fadeAnimation,
            child: CustomScrollView(
              slivers: [
                // Custom App Bar dengan Profile Header
                SliverAppBar(
                  expandedHeight: 280,
                  floating: false,
                  pinned: true,
                  backgroundColor: AppTheme.primaryColor,
                  flexibleSpace: FlexibleSpaceBar(
                    background: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            AppTheme.primaryColor,
                            AppTheme.primaryDark,
                            const Color(0xFF3730A3),
                          ],
                        ),
                      ),
                      child: SafeArea(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const SizedBox(height: 20),
                            // Profile Avatar
                            Stack(
                              children: [
                                Container(
                                  width: 110,
                                  height: 110,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white.withValues(
                                        alpha: 0.3,
                                      ),
                                      width: 4,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(
                                          alpha: 0.2,
                                        ),
                                        blurRadius: 20,
                                        offset: const Offset(0, 10),
                                      ),
                                    ],
                                  ),
                                  child: ClipOval(
                                    child: user.profileImageUrl.isEmpty
                                        ? Container(
                                            color: Colors.white,
                                            child: Icon(
                                              Icons.person_rounded,
                                              size: 60,
                                              color: AppTheme.primaryColor
                                                  .withValues(alpha: 0.7),
                                            ),
                                          )
                                        : Image.network(
                                            user.profileImageUrl,
                                            fit: BoxFit.cover,
                                            errorBuilder:
                                                (context, error, stackTrace) {
                                                  return Container(
                                                    color: Colors.white,
                                                    child: Icon(
                                                      Icons.person_rounded,
                                                      size: 60,
                                                      color: AppTheme
                                                          .primaryColor
                                                          .withValues(
                                                            alpha: 0.7,
                                                          ),
                                                    ),
                                                  );
                                                },
                                          ),
                                  ),
                                ),
                                // Edit Avatar Button
                                Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: GestureDetector(
                                    onTap: () => _showComingSoon(
                                      context,
                                      'Ubah Foto Profil',
                                    ),
                                    child: Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        shape: BoxShape.circle,
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withValues(
                                              alpha: 0.15,
                                            ),
                                            blurRadius: 8,
                                            offset: const Offset(0, 2),
                                          ),
                                        ],
                                      ),
                                      child: const Icon(
                                        Icons.camera_alt_rounded,
                                        size: 18,
                                        color: AppTheme.primaryColor,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            // User Name
                            Text(
                              user.name,
                              style: Theme.of(context).textTheme.headlineSmall
                                  ?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.5,
                                  ),
                            ),
                            const SizedBox(height: 6),
                            // User Email
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                user.email,
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.9),
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  actions: [
                    if (!isEditing)
                      Container(
                        margin: const EdgeInsets.only(right: 8),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: IconButton(
                          icon: const Icon(
                            Icons.edit_rounded,
                            color: Colors.white,
                            size: 22,
                          ),
                          onPressed: () => setState(() => isEditing = true),
                          tooltip: 'Edit Profil',
                        ),
                      ),
                  ],
                ),

                // Content
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        if (isEditing) ...[
                          _buildEditProfileSection(authService),
                        ] else ...[
                          // Stats Cards
                          _buildStatsSection(user),
                          const SizedBox(height: 24),

                          // Info Cards
                          _buildProfileInfoSection(user),
                          const SizedBox(height: 24),

                          // Data Anak Section
                          _buildMenuSection(
                            title: 'Data Keluarga',
                            icon: Icons.family_restroom_rounded,
                            iconColor: AppTheme.secondaryColor,
                            items: [
                              _MenuItem(
                                icon: Icons.child_care_rounded,
                                title: 'Data Anak',
                                subtitle:
                                    '${user.childrenIds.length} anak terdaftar',
                                iconBgColor: const Color(0xFFE0F2FE),
                                iconColor: const Color(0xFF0284C7),
                                onTap: () => Navigator.pushNamed(
                                  context,
                                  '/development-tracking',
                                ),
                              ),
                              _MenuItem(
                                icon: Icons.add_circle_outline_rounded,
                                title: 'Tambah Anak',
                                subtitle: 'Daftarkan anak baru',
                                iconBgColor: const Color(0xFFDCFCE7),
                                iconColor: const Color(0xFF16A34A),
                                onTap: () =>
                                    Navigator.pushNamed(context, '/add-child'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),

                          // Fitur Utama Section
                          _buildMenuSection(
                            title: 'Fitur Utama',
                            icon: Icons.star_rounded,
                            iconColor: AppTheme.accentColor,
                            items: [
                              _MenuItem(
                                icon: Icons.article_rounded,
                                title: 'Artikel Parenting',
                                subtitle: 'Tips dan panduan terbaik',
                                iconBgColor: const Color(0xFFFEF3C7),
                                iconColor: const Color(0xFFD97706),
                                onTap: () =>
                                    Navigator.pushNamed(context, '/articles'),
                              ),
                              _MenuItem(
                                icon: Icons.play_circle_rounded,
                                title: 'Video Edukasi',
                                subtitle: 'Konten video berkualitas',
                                iconBgColor: const Color(0xFFFFE4E6),
                                iconColor: const Color(0xFFE11D48),
                                onTap: () =>
                                    Navigator.pushNamed(context, '/videos'),
                              ),
                              _MenuItem(
                                icon: Icons.support_agent_rounded,
                                title: 'Konsultasi Ahli',
                                subtitle: 'Tanya langsung ke pakar',
                                iconBgColor: const Color(0xFFE0E7FF),
                                iconColor: const Color(0xFF4F46E5),
                                onTap: () => Navigator.pushNamed(
                                  context,
                                  '/consultation',
                                ),
                              ),
                              _MenuItem(
                                icon: Icons.trending_up_rounded,
                                title: 'Pantau Tumbuh Kembang',
                                subtitle: 'Lacak perkembangan anak',
                                iconBgColor: const Color(0xFFD1FAE5),
                                iconColor: const Color(0xFF059669),
                                onTap: () => Navigator.pushNamed(
                                  context,
                                  '/development-tracking',
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),

                          // Pengaturan Section
                          _buildMenuSection(
                            title: 'Pengaturan',
                            icon: Icons.settings_rounded,
                            iconColor: AppTheme.textLight,
                            items: [
                              _MenuItem(
                                icon: Icons.person_outline_rounded,
                                title: 'Edit Profil',
                                subtitle: 'Ubah data pribadi',
                                iconBgColor: const Color(0xFFF3E8FF),
                                iconColor: const Color(0xFF9333EA),
                                onTap: () => setState(() => isEditing = true),
                              ),
                              _MenuItem(
                                icon: Icons.lock_outline_rounded,
                                title: 'Keamanan Akun',
                                subtitle: 'Password & keamanan',
                                iconBgColor: const Color(0xFFECFDF5),
                                iconColor: const Color(0xFF10B981),
                                onTap: () =>
                                    Navigator.pushNamed(context, '/security'),
                              ),
                              _MenuItem(
                                icon: Icons.notifications_none_rounded,
                                title: 'Notifikasi',
                                subtitle: 'Atur preferensi notifikasi',
                                iconBgColor: const Color(0xFFFEF2F2),
                                iconColor: const Color(0xFFEF4444),
                                onTap: () => Navigator.pushNamed(
                                  context,
                                  '/notifications',
                                ),
                              ),
                              _MenuItem(
                                icon: Icons.dark_mode_outlined,
                                title: 'Tampilan',
                                subtitle: 'Tema & tampilan aplikasi',
                                iconBgColor: const Color(0xFFF1F5F9),
                                iconColor: const Color(0xFF475569),
                                onTap: () =>
                                    Navigator.pushNamed(context, '/appearance'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),

                          // Bantuan & Lainnya Section
                          _buildMenuSection(
                            title: 'Bantuan & Lainnya',
                            icon: Icons.help_outline_rounded,
                            iconColor: AppTheme.infoColor,
                            items: [
                              _MenuItem(
                                icon: Icons.headset_mic_rounded,
                                title: 'Pusat Bantuan',
                                subtitle: 'FAQ & panduan',
                                iconBgColor: const Color(0xFFDBEAFE),
                                iconColor: const Color(0xFF2563EB),
                                onTap: () =>
                                    Navigator.pushNamed(context, '/help'),
                              ),
                              _MenuItem(
                                icon: Icons.policy_outlined,
                                title: 'Kebijakan Privasi',
                                subtitle: 'Perlindungan data Anda',
                                iconBgColor: const Color(0xFFF5F5F4),
                                iconColor: const Color(0xFF78716C),
                                onTap: () => Navigator.pushNamed(
                                  context,
                                  '/privacy-policy',
                                ),
                              ),
                              _MenuItem(
                                icon: Icons.description_outlined,
                                title: 'Syarat & Ketentuan',
                                subtitle: 'Ketentuan penggunaan',
                                iconBgColor: const Color(0xFFF5F5F4),
                                iconColor: const Color(0xFF78716C),
                                onTap: () =>
                                    Navigator.pushNamed(context, '/terms'),
                              ),
                              _MenuItem(
                                icon: Icons.star_border_rounded,
                                title: 'Beri Rating',
                                subtitle: 'Bantu kami berkembang',
                                iconBgColor: const Color(0xFFFEF9C3),
                                iconColor: const Color(0xFFCA8A04),
                                onTap: () =>
                                    Navigator.pushNamed(context, '/rate-app'),
                              ),
                              _MenuItem(
                                icon: Icons.info_outline_rounded,
                                title: 'Tentang Aplikasi',
                                subtitle: 'Versi ${AppConstants.appVersion}',
                                iconBgColor: const Color(0xFFE0E7FF),
                                iconColor: const Color(0xFF6366F1),
                                onTap: () => _showAboutDialog(context),
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),

                          // Logout Button
                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: AppTheme.warningColor.withValues(
                                    alpha: 0.2,
                                  ),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: ElevatedButton(
                              onPressed: _logout,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppTheme.warningColor,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 16,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                elevation: 0,
                              ),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.logout_rounded, size: 22),
                                  SizedBox(width: 10),
                                  Text(
                                    'Keluar dari Akun',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 32),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatsSection(user) {
    return Container(
      padding: const EdgeInsets.all(20),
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
      child: Row(
        children: [
          Expanded(
            child: _buildStatItem(
              icon: Icons.child_care_rounded,
              iconColor: const Color(0xFF0EA5E9),
              iconBgColor: const Color(0xFFE0F2FE),
              value: '${user.childrenIds.length}',
              label: 'Anak',
            ),
          ),
          Container(width: 1, height: 50, color: AppTheme.borderColor),
          Expanded(
            child: _buildStatItem(
              icon: Icons.calendar_month_rounded,
              iconColor: const Color(0xFF8B5CF6),
              iconBgColor: const Color(0xFFF3E8FF),
              value: _getDaysSinceJoined(user.createdAt),
              label: 'Hari',
            ),
          ),
          Container(width: 1, height: 50, color: AppTheme.borderColor),
          Expanded(
            child: _buildStatItem(
              icon: Icons.verified_rounded,
              iconColor: const Color(0xFF10B981),
              iconBgColor: const Color(0xFFD1FAE5),
              value: 'Aktif',
              label: 'Status',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    required IconData icon,
    required Color iconColor,
    required Color iconBgColor,
    required String value,
    required String label,
  }) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: iconBgColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: iconColor, size: 24),
        ),
        const SizedBox(height: 10),
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppTheme.textDark,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: AppTheme.textLight),
        ),
      ],
    );
  }

  String _getDaysSinceJoined(DateTime createdAt) {
    final days = DateTime.now().difference(createdAt).inDays;
    return days.toString();
  }

  Widget _buildProfileInfoSection(user) {
    return Container(
      padding: const EdgeInsets.all(20),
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
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.badge_rounded,
                  color: AppTheme.primaryColor,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Informasi Profil',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _buildProfileInfoItem(
            icon: Icons.phone_rounded,
            label: 'Nomor Telepon',
            value: user.phoneNumber.isEmpty ? 'Belum diisi' : user.phoneNumber,
          ),
          const Divider(height: 24),
          _buildProfileInfoItem(
            icon: Icons.calendar_today_rounded,
            label: 'Bergabung Sejak',
            value:
                '${user.createdAt.day} ${_getMonthName(user.createdAt.month)} ${user.createdAt.year}',
          ),
          if (user.lastLogin != null) ...[
            const Divider(height: 24),
            _buildProfileInfoItem(
              icon: Icons.access_time_rounded,
              label: 'Terakhir Login',
              value: _formatLastLogin(user.lastLogin!),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildProfileInfoItem({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppTheme.backgroundColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: AppTheme.textLight, size: 20),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(fontSize: 12, color: AppTheme.textLight),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textDark,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _formatLastLogin(DateTime lastLogin) {
    final now = DateTime.now();
    final diff = now.difference(lastLogin);

    if (diff.inMinutes < 1) {
      return 'Baru saja';
    } else if (diff.inHours < 1) {
      return '${diff.inMinutes} menit yang lalu';
    } else if (diff.inDays < 1) {
      return '${diff.inHours} jam yang lalu';
    } else if (diff.inDays < 7) {
      return '${diff.inDays} hari yang lalu';
    } else {
      return '${lastLogin.day} ${_getMonthName(lastLogin.month)} ${lastLogin.year}';
    }
  }

  Widget _buildMenuSection({
    required String title,
    required IconData icon,
    required Color iconColor,
    required List<_MenuItem> items,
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
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: iconColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: iconColor, size: 20),
                ),
                const SizedBox(width: 12),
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
          ...items.map((item) => _buildMenuItem(item)),
        ],
      ),
    );
  }

  Widget _buildMenuItem(_MenuItem item) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: item.onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: item.iconBgColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(item.icon, color: item.iconColor, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textDark,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.subtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppTheme.textLight,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: AppTheme.textLighter,
                size: 24,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEditProfileSection(AuthService authService) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(24),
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
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.edit_rounded,
                      color: AppTheme.primaryColor,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Text(
                    'Edit Profil',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textDark,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Name Field
              _buildTextField(
                controller: nameController,
                label: 'Nama Lengkap',
                hint: 'Masukkan nama lengkap',
                icon: Icons.person_outline_rounded,
              ),
              const SizedBox(height: 20),

              // Email Field (Read-only)
              _buildTextField(
                controller: emailController,
                label: 'Email',
                hint: 'Email Anda',
                icon: Icons.email_outlined,
                enabled: false,
              ),
              const SizedBox(height: 20),

              // Phone Field
              _buildTextField(
                controller: phoneController,
                label: 'Nomor Telepon',
                hint: 'Masukkan nomor telepon',
                icon: Icons.phone_outlined,
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 28),

              // Save Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isSaving ? null : _saveProfile,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                  child: isSaving
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          ),
                        )
                      : const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.check_rounded, size: 22),
                            SizedBox(width: 10),
                            Text(
                              'Simpan Perubahan',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
              const SizedBox(height: 12),

              // Cancel Button
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    setState(() => isEditing = false);
                    nameController.text = authService.currentUser?.name ?? '';
                    phoneController.text =
                        authService.currentUser?.phoneNumber ?? '';
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.textDark,
                    side: const BorderSide(
                      color: AppTheme.borderColor,
                      width: 1.5,
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.close_rounded, size: 22),
                      SizedBox(width: 10),
                      Text(
                        'Batal',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    bool enabled = true,
    TextInputType? keyboardType,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppTheme.textDark,
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: controller,
          enabled: enabled,
          keyboardType: keyboardType,
          style: const TextStyle(fontSize: 15, color: AppTheme.textDark),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: AppTheme.textLighter),
            prefixIcon: Icon(
              icon,
              color: enabled ? AppTheme.primaryColor : AppTheme.textLighter,
            ),
            filled: true,
            fillColor: enabled
                ? AppTheme.backgroundColor
                : const Color(0xFFF1F5F9),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(
                color: AppTheme.borderColor,
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(
                color: AppTheme.primaryColor,
                width: 2,
              ),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(
                color: AppTheme.borderColor,
                width: 1,
              ),
            ),
          ),
        ),
      ],
    );
  }

  String _getMonthName(int month) {
    const months = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember',
    ];
    return months[month - 1];
  }
}

class _MenuItem {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color iconBgColor;
  final Color iconColor;
  final VoidCallback onTap;

  _MenuItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.iconBgColor,
    required this.iconColor,
    required this.onTap,
  });
}
