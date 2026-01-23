import 'package:flutter/material.dart';
import '../utils/theme.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() => _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState extends State<NotificationSettingsScreen> {
  // General Notifications
  bool _allNotifications = true;
  bool _pushNotifications = true;
  bool _emailNotifications = true;
  
  // Content Notifications
  bool _articleNotifications = true;
  bool _videoNotifications = true;
  bool _tipsNotifications = true;
  
  // Reminder Notifications
  bool _developmentReminders = true;
  bool _consultationReminders = true;
  bool _activityReminders = false;
  
  // Promotional
  bool _promotionalNotifications = false;
  bool _newsletterNotifications = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Pengaturan Notifikasi'),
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
                      Icons.notifications_rounded,
                      size: 40,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Kelola Notifikasi',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Atur notifikasi sesuai kebutuhan Anda',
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
                children: [
                  // Master Switch
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          _allNotifications 
                            ? AppTheme.primaryColor.withValues(alpha: 0.1)
                            : AppTheme.backgroundColor,
                          Colors.white,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: _allNotifications 
                          ? AppTheme.primaryColor.withValues(alpha: 0.3)
                          : AppTheme.borderColor,
                      ),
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
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: _allNotifications
                              ? AppTheme.primaryColor
                              : AppTheme.textLighter,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(
                            _allNotifications 
                              ? Icons.notifications_active_rounded
                              : Icons.notifications_off_rounded,
                            color: Colors.white,
                            size: 26,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Semua Notifikasi',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.textDark,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _allNotifications 
                                  ? 'Notifikasi aktif'
                                  : 'Notifikasi dimatikan',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: _allNotifications 
                                    ? AppTheme.successColor
                                    : AppTheme.textLight,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Switch(
                          value: _allNotifications,
                          onChanged: (v) => setState(() {
                            _allNotifications = v;
                            if (!v) {
                              _pushNotifications = false;
                              _emailNotifications = false;
                            }
                          }),
                          activeColor: AppTheme.primaryColor,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Notification Channels
                  _buildSectionCard(
                    title: 'Saluran Notifikasi',
                    icon: Icons.tune_rounded,
                    iconColor: const Color(0xFF6366F1),
                    children: [
                      _buildSwitchItem(
                        icon: Icons.phone_android_rounded,
                        title: 'Push Notification',
                        subtitle: 'Notifikasi langsung di perangkat',
                        value: _pushNotifications,
                        onChanged: _allNotifications
                            ? (v) => setState(() => _pushNotifications = v)
                            : null,
                      ),
                      const Divider(height: 1),
                      _buildSwitchItem(
                        icon: Icons.email_rounded,
                        title: 'Email',
                        subtitle: 'Kirim notifikasi via email',
                        value: _emailNotifications,
                        onChanged: _allNotifications
                            ? (v) => setState(() => _emailNotifications = v)
                            : null,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Content Notifications
                  _buildSectionCard(
                    title: 'Konten & Update',
                    icon: Icons.article_rounded,
                    iconColor: const Color(0xFFF59E0B),
                    children: [
                      _buildSwitchItem(
                        icon: Icons.newspaper_rounded,
                        title: 'Artikel Baru',
                        subtitle: 'Pemberitahuan artikel terbaru',
                        value: _articleNotifications,
                        onChanged: _allNotifications
                            ? (v) => setState(() => _articleNotifications = v)
                            : null,
                      ),
                      const Divider(height: 1),
                      _buildSwitchItem(
                        icon: Icons.play_circle_rounded,
                        title: 'Video Baru',
                        subtitle: 'Pemberitahuan video terbaru',
                        value: _videoNotifications,
                        onChanged: _allNotifications
                            ? (v) => setState(() => _videoNotifications = v)
                            : null,
                      ),
                      const Divider(height: 1),
                      _buildSwitchItem(
                        icon: Icons.lightbulb_rounded,
                        title: 'Tips Harian',
                        subtitle: 'Tips parenting setiap hari',
                        value: _tipsNotifications,
                        onChanged: _allNotifications
                            ? (v) => setState(() => _tipsNotifications = v)
                            : null,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Reminder Notifications
                  _buildSectionCard(
                    title: 'Pengingat',
                    icon: Icons.alarm_rounded,
                    iconColor: const Color(0xFF10B981),
                    children: [
                      _buildSwitchItem(
                        icon: Icons.child_care_rounded,
                        title: 'Perkembangan Anak',
                        subtitle: 'Pengingat milestone anak',
                        value: _developmentReminders,
                        onChanged: _allNotifications
                            ? (v) => setState(() => _developmentReminders = v)
                            : null,
                      ),
                      const Divider(height: 1),
                      _buildSwitchItem(
                        icon: Icons.calendar_month_rounded,
                        title: 'Jadwal Konsultasi',
                        subtitle: 'Pengingat konsultasi terjadwal',
                        value: _consultationReminders,
                        onChanged: _allNotifications
                            ? (v) => setState(() => _consultationReminders = v)
                            : null,
                      ),
                      const Divider(height: 1),
                      _buildSwitchItem(
                        icon: Icons.sports_esports_rounded,
                        title: 'Aktivitas & Permainan',
                        subtitle: 'Rekomendasi aktivitas harian',
                        value: _activityReminders,
                        onChanged: _allNotifications
                            ? (v) => setState(() => _activityReminders = v)
                            : null,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Promotional
                  _buildSectionCard(
                    title: 'Promosi & Newsletter',
                    icon: Icons.campaign_rounded,
                    iconColor: const Color(0xFFEC4899),
                    children: [
                      _buildSwitchItem(
                        icon: Icons.local_offer_rounded,
                        title: 'Promosi & Penawaran',
                        subtitle: 'Info promo dan diskon',
                        value: _promotionalNotifications,
                        onChanged: _allNotifications
                            ? (v) => setState(() => _promotionalNotifications = v)
                            : null,
                      ),
                      const Divider(height: 1),
                      _buildSwitchItem(
                        icon: Icons.mail_rounded,
                        title: 'Newsletter Mingguan',
                        subtitle: 'Rangkuman konten mingguan',
                        value: _newsletterNotifications,
                        onChanged: _allNotifications
                            ? (v) => setState(() => _newsletterNotifications = v)
                            : null,
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Quiet Hours
                  Container(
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
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: const Color(0xFF8B5CF6).withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.bedtime_rounded,
                                color: Color(0xFF8B5CF6),
                                size: 22,
                              ),
                            ),
                            const SizedBox(width: 14),
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Jam Tenang',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: AppTheme.textDark,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    'Tidak ada notifikasi pada jam tertentu',
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: AppTheme.textLight,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: _buildTimeCard('Mulai', '22:00', Icons.nightlight_rounded),
                            ),
                            const SizedBox(width: 12),
                            const Icon(Icons.arrow_forward_rounded, color: AppTheme.textLighter),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildTimeCard('Selesai', '07:00', Icons.wb_sunny_rounded),
                            ),
                          ],
                        ),
                      ],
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

  Widget _buildTimeCard(String label, String time, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: AppTheme.primaryColor, size: 24),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: AppTheme.textLight,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            time,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppTheme.textDark,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required Color iconColor,
    required List<Widget> children,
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
          ...children,
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildSwitchItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool>? onChanged,
  }) {
    final isEnabled = onChanged != null;
    return Opacity(
      opacity: isEnabled ? 1.0 : 0.5,
      child: Padding(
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
      ),
    );
  }
}
