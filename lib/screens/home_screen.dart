import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:math';
import '../models/child.dart';
import '../utils/theme.dart';
import '../utils/auth_service.dart';
import '../utils/animations.dart';
import '../data/dummy_data.dart';
import '../widgets/category_card.dart';
import '../widgets/article_card.dart';
import '../widgets/video_card.dart';
import 'age_selection_screen.dart';
import 'articles_screen.dart';
import 'videos_screen.dart';
import 'consultation_screen.dart';
import 'development_tracking_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  AgeCategory? selectedAge;
  String selectedChildName = 'Pilih Anak';
  bool isHoveringButton = false;

  void _selectAge() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AgeSelectionScreen(),
      ),
    );
    
    if (result != null && result is AgeCategory) {
      setState(() {
        selectedAge = result;
        selectedChildName = 'Anak ${result.label}';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: CustomScrollView(
        slivers: [
          // Modern Professional Header
          SliverAppBar(
            expandedHeight: 220,
            floating: false,
            pinned: true,
            backgroundColor: AppTheme.primaryColor,
            elevation: 0,
            automaticallyImplyLeading: false,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF7C3AED), // Purple
                      Color(0xFF6366F1), // Indigo
                      Color(0xFF4F46E5), // Darker Indigo
                    ],
                  ),
                ),
                child: Stack(
                  children: [
                    // Decorative pattern - dots grid
                    Positioned.fill(
                      child: CustomPaint(
                        painter: DotPatternPainter(),
                      ),
                    ),
                    // Top decorative blob
                    Positioned(
                      right: -60,
                      top: -40,
                      child: Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              Colors.white.withValues(alpha: 0.15),
                              Colors.white.withValues(alpha: 0.0),
                            ],
                          ),
                        ),
                      ),
                    ),
                    // Bottom decorative blob
                    Positioned(
                      left: -80,
                      bottom: 20,
                      child: Container(
                        width: 180,
                        height: 180,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              AppTheme.secondaryColor.withValues(alpha: 0.2),
                              AppTheme.secondaryColor.withValues(alpha: 0.0),
                            ],
                          ),
                        ),
                      ),
                    ),
                    // Main content
                    SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Top bar with notification and profile
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // App branding
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withValues(alpha: 0.15),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: const Icon(
                                        Icons.child_care_rounded,
                                        color: Colors.white,
                                        size: 24,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Parenting',
                                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16,
                                            letterSpacing: -0.3,
                                          ),
                                        ),
                                        Text(
                                          'Digital',
                                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                            color: Colors.white.withValues(alpha: 0.8),
                                            fontWeight: FontWeight.w500,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                // Action buttons
                                Row(
                                  children: [
                                    // Notification button
                                    Container(
                                      margin: const EdgeInsets.only(right: 12),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withValues(alpha: 0.15),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Material(
                                        color: Colors.transparent,
                                        child: InkWell(
                                          onTap: () {
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(
                                                content: const Text('Tidak ada notifikasi baru'),
                                                behavior: SnackBarBehavior.floating,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius: BorderRadius.circular(10),
                                                ),
                                              ),
                                            );
                                          },
                                          borderRadius: BorderRadius.circular(12),
                                          child: Container(
                                            padding: const EdgeInsets.all(10),
                                            child: Stack(
                                              children: [
                                                const Icon(
                                                  Icons.notifications_outlined,
                                                  color: Colors.white,
                                                  size: 22,
                                                ),
                                                Positioned(
                                                  right: 0,
                                                  top: 0,
                                                  child: Container(
                                                    width: 8,
                                                    height: 8,
                                                    decoration: BoxDecoration(
                                                      color: AppTheme.secondaryColor,
                                                      shape: BoxShape.circle,
                                                      border: Border.all(
                                                        color: AppTheme.primaryColor,
                                                        width: 1.5,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    // Profile button
                                    Consumer<AuthService>(
                                      builder: (context, authService, _) {
                                        final user = authService.currentUser;
                                        return GestureDetector(
                                          onTap: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) => const ProfileScreen(),
                                              ),
                                            );
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.all(2),
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                color: Colors.white,
                                                width: 2,
                                              ),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.black.withValues(alpha: 0.2),
                                                  blurRadius: 8,
                                                  offset: const Offset(0, 2),
                                                ),
                                              ],
                                            ),
                                            child: CircleAvatar(
                                              radius: 18,
                                              backgroundColor: Colors.white.withValues(alpha: 0.2),
                                              backgroundImage: user?.profileImageUrl.isNotEmpty == true
                                                  ? NetworkImage(user!.profileImageUrl)
                                                  : null,
                                              child: user?.profileImageUrl.isEmpty ?? true
                                                  ? const Icon(
                                                      Icons.person,
                                                      color: Colors.white,
                                                      size: 20,
                                                    )
                                                  : null,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const Spacer(),
                            // Greeting section
                            Consumer<AuthService>(
                              builder: (context, authService, _) {
                                final userName = authService.currentUser?.name ?? 'Orang Tua';
                                return TweenAnimationBuilder<double>(
                                  tween: Tween(begin: 0, end: 1),
                                  duration: const Duration(milliseconds: 800),
                                  curve: Curves.easeOutCubic,
                                  builder: (context, value, _) {
                                    return Opacity(
                                      opacity: value,
                                      child: Transform.translate(
                                        offset: Offset(0, 20 * (1 - value)),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Text(
                                                  'Halo, ',
                                                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                                    color: Colors.white.withValues(alpha: 0.9),
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: 26,
                                                  ),
                                                ),
                                                Text(
                                                  '$userName! ',
                                                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 26,
                                                  ),
                                                ),
                                                const Text(
                                                  '👋',
                                                  style: TextStyle(fontSize: 24),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 8),
                                            Container(
                                              padding: const EdgeInsets.symmetric(
                                                horizontal: 14,
                                                vertical: 8,
                                              ),
                                              decoration: BoxDecoration(
                                                color: Colors.white.withValues(alpha: 0.15),
                                                borderRadius: BorderRadius.circular(20),
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Icon(
                                                    Icons.auto_awesome,
                                                    color: AppTheme.accentLight,
                                                    size: 16,
                                                  ),
                                                  const SizedBox(width: 8),
                                                  Text(
                                                    'Pantau tumbuh kembang anak Anda',
                                                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                                      color: Colors.white.withValues(alpha: 0.95),
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 13,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Bottom curved edge
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        height: 20,
                        decoration: BoxDecoration(
                          color: AppTheme.backgroundColor,
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(24),
                            topRight: Radius.circular(24),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Quick Action - Select Age
                  if (selectedAge == null)
                    CustomAnimations.slideInFromBottomAnimation(
                      duration: const Duration(milliseconds: 700),
                      offset: 60,
                      child: MouseRegion(
                        cursor: SystemMouseCursors.click,
                        onEnter: (_) => setState(() => isHoveringButton = true),
                        onExit: (_) => setState(() => isHoveringButton = false),
                        child: GestureDetector(
                          onTap: _selectAge,
                          child: TweenAnimationBuilder<double>(
                            tween: Tween(begin: 0, end: isHoveringButton ? 1 : 0),
                            duration: const Duration(milliseconds: 300),
                            builder: (context, hoverValue, _) {
                              return Transform.translate(
                                offset: Offset(0, -4 * hoverValue),
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                                    gradient: LinearGradient(
                                      colors: [
                                        AppTheme.secondaryColor,
                                        AppTheme.secondaryColor.withValues(alpha: 0.75),
                                      ],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: AppTheme.secondaryColor.withValues(alpha: 0.35 + (hoverValue * 0.15)),
                                        blurRadius: 24 + (hoverValue * 12),
                                        offset: Offset(0, 10 + (hoverValue * 5)),
                                      ),
                                      BoxShadow(
                                        color: AppTheme.secondaryColor.withValues(alpha: 0.1 + (hoverValue * 0.1)),
                                        blurRadius: 48 + (hoverValue * 20),
                                        offset: Offset(0, 24 + (hoverValue * 8)),
                                      ),
                                    ],
                                  ),
                                  padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                                  child: Row(
                                    children: [
                                      TweenAnimationBuilder<double>(
                                        tween: Tween(begin: 0, end: 1),
                                        duration: const Duration(milliseconds: 900),
                                        curve: Curves.easeOutBack,
                                        builder: (context, value, _) {
                                          return Transform.scale(
                                            scale: 0.4 + (value * 0.6),
                                            child: Opacity(
                                              opacity: (value * 1.0).clamp(0.0, 1.0),
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color: Colors.white.withValues(alpha: 0.25 + (hoverValue * 0.1)),
                                                  borderRadius: BorderRadius.circular(14),
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: Colors.white.withValues(alpha: 0.2 + (hoverValue * 0.15)),
                                                      blurRadius: 12 + (hoverValue * 8),
                                                    ),
                                                  ],
                                                ),
                                                padding: const EdgeInsets.all(14),
                                                child: Icon(
                                                  Icons.child_care,
                                                  color: Colors.white,
                                                  size: 28 + (hoverValue * 4),
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                      const SizedBox(width: 16),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            TweenAnimationBuilder<double>(
                                              tween: Tween(begin: 0, end: 1),
                                              duration: const Duration(milliseconds: 800),
                                              curve: Curves.easeOutCubic,
                                              builder: (context, value, _) {
                                                return Transform.translate(
                                                  offset: Offset(20 * (1 - value), 0),
                                                  child: Opacity(
                                                    opacity: (value * 1.0).clamp(0.0, 1.0),
                                                    child: Text(
                                                      'Mulai Sekarang',
                                                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                                        color: Colors.white,
                                                        fontWeight: FontWeight.bold,
                                                        fontSize: 15,
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              },
                                            ),
                                            const SizedBox(height: 5),
                                            TweenAnimationBuilder<double>(
                                              tween: Tween(begin: 0, end: 1),
                                              duration: const Duration(milliseconds: 900),
                                              curve: Curves.easeOutCubic,
                                              builder: (context, value, _) {
                                                return Transform.translate(
                                                  offset: Offset(20 * (1 - value), 0),
                                                  child: Opacity(
                                                    opacity: (value * 1.0).clamp(0.0, 1.0),
                                                    child: Text(
                                                      'Pilih usia anak untuk konten dipersonalisasi',
                                                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                                        color: Colors.white.withValues(alpha: 0.85),
                                                        fontSize: 11,
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                      TweenAnimationBuilder<double>(
                                        tween: Tween(begin: 0, end: 1),
                                        duration: const Duration(milliseconds: 1200),
                                        builder: (context, value, _) {
                                          return Transform.translate(
                                            offset: Offset(value * 4 + (hoverValue * 2), 0),
                                            child: Icon(
                                              Icons.arrow_forward_ios,
                                              color: Colors.white.withValues(alpha: 0.85 + (hoverValue * 0.15)),
                                              size: 16 + (hoverValue * 2),
                                            ),
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    )
                  else ...[
                    // Selected child info with animation
                    CustomAnimations.scaleAnimation(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                          gradient: LinearGradient(
                            colors: [
                              AppTheme.primaryColor.withValues(alpha: 0.1),
                              AppTheme.primaryLight.withValues(alpha: 0.05),
                            ],
                          ),
                          border: Border.all(
                            color: AppTheme.primaryColor.withValues(alpha: 0.2),
                            width: 1.5,
                          ),
                        ),
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: AppTheme.primaryColor.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              padding: const EdgeInsets.all(12),
                              child: const Icon(
                                Icons.child_friendly,
                                color: AppTheme.primaryColor,
                                size: 28,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Anda Memilih',
                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: AppTheme.textLight,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    selectedChildName,
                                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                      color: AppTheme.textDark,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            TextButton.icon(
                              onPressed: _selectAge,
                              icon: const Icon(Icons.edit_outlined, size: 18),
                              label: const Text('Ubah'),
                              style: TextButton.styleFrom(
                                foregroundColor: AppTheme.primaryColor,
                                padding: const EdgeInsets.symmetric(horizontal: 12),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 32),
                  
                  // Main Features Grid with Animation
                  CustomAnimations.slideInFromBottomAnimation(
                    duration: const Duration(milliseconds: 800),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                AppTheme.primaryColor.withValues(alpha: 0.1),
                                AppTheme.secondaryColor.withValues(alpha: 0.05),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AppTheme.primaryColor.withValues(alpha: 0.15),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppTheme.primaryColor.withValues(alpha: 0.08),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          child: Row(
                            children: [
                              TweenAnimationBuilder<double>(
                                tween: Tween(begin: 0, end: 1),
                                duration: const Duration(milliseconds: 1200),
                                builder: (context, value, _) {
                                  return Transform.rotate(
                                    angle: value * 6.28,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            AppTheme.primaryColor,
                                            AppTheme.primaryLight,
                                          ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ),
                                        borderRadius: BorderRadius.circular(10),
                                        boxShadow: [
                                          BoxShadow(
                                            color: AppTheme.primaryColor.withValues(alpha: 0.25),
                                            blurRadius: 12,
                                            offset: const Offset(0, 4),
                                          ),
                                        ],
                                      ),
                                      padding: const EdgeInsets.all(9),
                                      child: const Icon(
                                        Icons.star,
                                        color: Colors.white,
                                        size: 20,
                                      ),
                                    ),
                                  );
                                },
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Fitur Utama',
                                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.w700,
                                        color: AppTheme.textDark,
                                        fontSize: 16,
                                        letterSpacing: 0.2,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Akses semua layanan dalam satu aplikasi',
                                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                        color: AppTheme.textLight,
                                        fontSize: 12,
                                        height: 1.3,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 18),
                        GridView.builder(
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 1.0,
                          ),
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: 4,
                          itemBuilder: (context, index) {
                            final cards = [
                              {
                                'title': 'Artikel',
                                'subtitle': 'Edukasi Parenting',
                                'icon': Icons.article,
                                'color': AppTheme.primaryColor,
                                'badge': 15,
                                'onTap': () => Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => const ArticlesScreen()),
                                ),
                              },
                              {
                                'title': 'Video',
                                'subtitle': 'Tips & Panduan',
                                'icon': Icons.video_library,
                                'color': AppTheme.secondaryColor,
                                'badge': 12,
                                'onTap': () => Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => const VideosScreen()),
                                ),
                              },
                              {
                                'title': 'Konsultasi',
                                'subtitle': 'Profesional Online',
                                'icon': Icons.person_outline,
                                'color': AppTheme.accentColor,
                                'badge': 8,
                                'onTap': () => Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => const ConsultationScreen()),
                                ),
                              },
                              {
                                'title': 'Catatan',
                                'subtitle': 'Perkembangan Anak',
                                'icon': Icons.note_alt,
                                'color': const Color(0xFFEC4899),
                                'badge': null,
                                'onTap': () => Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => const DevelopmentTrackingScreen()),
                                ),
                              },
                            ];
                            
                            final card = cards[index];
                            
                            return TweenAnimationBuilder<double>(
                              tween: Tween(begin: 0, end: 1),
                              duration: Duration(milliseconds: 600 + (index * 100)),
                              curve: Curves.easeOutBack,
                              builder: (context, value, _) {
                                return Transform.translate(
                                  offset: Offset(0, 30 * (1 - value)),
                                  child: Opacity(
                                    opacity: value.clamp(0.0, 1.0),
                                    child: CategoryCard(
                                      title: card['title'] as String,
                                      subtitle: card['subtitle'] as String,
                                      icon: card['icon'] as IconData,
                                      backgroundColor: card['color'] as Color,
                                      badgeCount: card['badge'] as int?,
                                      onTap: card['onTap'] as VoidCallback,
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 36),

                  // Featured Articles with header
                  CustomAnimations.slideInFromBottomAnimation(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                AppTheme.primaryColor.withValues(alpha: 0.08),
                                AppTheme.accentColor.withValues(alpha: 0.04),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: AppTheme.primaryColor.withValues(alpha: 0.1),
                              width: 1.2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppTheme.primaryColor.withValues(alpha: 0.06),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: [
                                                AppTheme.accentColor,
                                                AppTheme.accentColor.withValues(alpha: 0.7),
                                              ],
                                              begin: Alignment.topLeft,
                                              end: Alignment.bottomRight,
                                            ),
                                            borderRadius: BorderRadius.circular(10),
                                            boxShadow: [
                                              BoxShadow(
                                                color: AppTheme.accentColor.withValues(alpha: 0.2),
                                                blurRadius: 10,
                                                offset: const Offset(0, 3),
                                              ),
                                            ],
                                          ),
                                          padding: const EdgeInsets.all(9),
                                          child: const Icon(
                                            Icons.trending_up,
                                            color: Colors.white,
                                            size: 20,
                                          ),
                                        ),
                                      const SizedBox(width: 8),
                                      Text(
                                        'Artikel Terbaru',
                                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: AppTheme.textDark,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Informasi terkini untuk orang tua',
                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: AppTheme.textLight,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const ArticlesScreen(),
                                  ),
                                );
                              },
                              child: Text(
                                'Lihat Semua',
                                style: TextStyle(
                                  color: AppTheme.primaryColor,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Articles List
                      SizedBox(
                        height: 280,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: 3,
                          itemBuilder: (context, index) {
                            final articles = DummyData.getArticles();
                            return Padding(
                              padding: EdgeInsets.only(
                                left: index == 0 ? 0 : 8,
                                right: 8,
                              ),
                              child: SizedBox(
                                width: 200,
                                child: ArticleCard(
                                  article: articles[index],
                                  onTap: () {},
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  ),
                  const SizedBox(height: 36),

                  // Featured Videos
                  CustomAnimations.slideInFromBottomAnimation(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                AppTheme.secondaryColor.withValues(alpha: 0.08),
                                AppTheme.primaryColor.withValues(alpha: 0.04),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: AppTheme.secondaryColor.withValues(alpha: 0.1),
                              width: 1.2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppTheme.secondaryColor.withValues(alpha: 0.06),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                      Container(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              AppTheme.secondaryColor,
                                              AppTheme.secondaryColor.withValues(alpha: 0.7),
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                          ),
                                          borderRadius: BorderRadius.circular(10),
                                          boxShadow: [
                                            BoxShadow(
                                              color: AppTheme.secondaryColor.withValues(alpha: 0.2),
                                              blurRadius: 10,
                                              offset: const Offset(0, 3),
                                            ),
                                          ],
                                        ),
                                        padding: const EdgeInsets.all(9),
                                        child: const Icon(
                                          Icons.play_circle_outline,
                                          color: Colors.white,
                                          size: 20,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Text(
                                        'Video Populer',
                                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                          fontWeight: FontWeight.w700,
                                          color: AppTheme.textDark,
                                          fontSize: 16,
                                          letterSpacing: 0.2,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Tips dan panduan praktis',
                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: AppTheme.textLight,
                                      fontSize: 12,
                                      height: 1.3,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const VideosScreen(),
                                  ),
                                );
                              },
                              child: Text(
                                'Lihat Semua',
                                style: TextStyle(
                                  color: AppTheme.secondaryColor,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        height: 240,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: 3,
                          itemBuilder: (context, index) {
                            final videos = DummyData.getVideos();
                            return Padding(
                              padding: EdgeInsets.only(
                                left: index == 0 ? 0 : 8,
                                right: 8,
                              ),
                              child: SizedBox(
                                width: 180,
                                child: VideoCard(
                                  video: videos[index],
                                  onTap: () {},
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Dot pattern painter for professional look
class DotPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.06)
      ..style = PaintingStyle.fill;

    const double spacing = 24;
    const double radius = 1.5;

    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), radius, paint);
      }
    }
  }

  @override
  bool shouldRepaint(DotPatternPainter oldDelegate) => false;
}

class WavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.15)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    Path path = Path();
    path.moveTo(0, size.height * 0.6);
    
    for (double i = 0; i <= size.width; i += 10) {
      path.lineTo(
        i,
        size.height * 0.6 + sin(i / size.width * 10) * 4,
      );
    }
    
    path.lineTo(size.width, 0);
    path.lineTo(0, 0);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(WavePainter oldDelegate) => false;
}
