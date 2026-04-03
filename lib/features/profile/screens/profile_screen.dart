import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/data/mock_data.dart';
import '../../../core/navigation/app_router.dart';
import '../../../core/theme/colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/section_header.dart';
import '../widgets/profile_stat_card.dart';
import 'notifications_settings_screen.dart';
import 'privacy_settings_screen.dart';
import 'appearance_settings_screen.dart';
import 'help_support_screen.dart';
import 'about_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final user = MockData.currentUser;
    final settingsKey = GlobalKey();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {
              Scrollable.ensureVisible(
                settingsKey.currentContext!,
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeInOut,
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          physics: const ClampingScrollPhysics(),
          padding: const EdgeInsets.all(16),
          children: [
            // Avatar + user info
            Center(
              child: Column(
                children: [
                  Container(
                    width: 84,
                    height: 84,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [AppColors.primary, AppColors.primaryLight],
                      ),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3),
                    ),
                    child: Center(
                      child: Text(
                        user.name.split(' ').map((w) => w[0]).take(2).join(),
                        style: theme.textTheme.headlineMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(user.name, style: theme.textTheme.headlineSmall),
                  const SizedBox(height: 4),
                  Text(user.email, style: theme.textTheme.bodyMedium),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.eco, color: Colors.white, size: 14),
                        const SizedBox(width: 6),
                        Text(
                          'Level ${user.level} · Eco Champion',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: Colors.white,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Stats row
            Row(
              children: [
                ProfileStatCard(
                  emoji: '🌱',
                  value: Formatters.formatPoints(user.ecoPoints),
                  label: 'Eco Points',
                  color: AppColors.primary,
                ),
                const SizedBox(width: 10),
                ProfileStatCard(
                  emoji: '☁️',
                  value: Formatters.formatCarbon(user.carbonSaved),
                  label: 'CO₂ Saved',
                  color: AppColors.accentBlue,
                ),
                const SizedBox(width: 10),
                ProfileStatCard(
                  emoji: '🏆',
                  value: '#${user.rank}',
                  label: 'Rank',
                  color: AppColors.accent,
                ),
                const SizedBox(width: 10),
                ProfileStatCard(
                  emoji: '✅',
                  value: '${user.challengesCompleted}',
                  label: 'Challenges',
                  color: AppColors.success,
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Streak
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.accent.withValues(alpha: 0.15),
                    AppColors.accent.withValues(alpha: 0.05),
                  ],
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                    color: AppColors.accent.withValues(alpha: 0.3)),
              ),
              child: Row(
                children: [
                  const Text('🔥', style: TextStyle(fontSize: 32)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${user.streakDays}-Day Streak!',
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: AppColors.accent,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          'Keep logging daily to grow your streak',
                          style: theme.textTheme.bodySmall,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Badges
            const SectionHeader(title: 'Badges Earned'),
            const SizedBox(height: 12),
            _BadgesGrid(badges: user.badges),
            const SizedBox(height: 24),
            // Settings list
            SectionHeader(key: settingsKey, title: 'Settings'),
            const SizedBox(height: 12),
            _SettingsList(context: context),
            const SizedBox(height: 16),
            // Sign out
            OutlinedButton.icon(
              onPressed: () => context.go(AppRouter.signIn),
              icon: const Icon(Icons.logout),
              label: const Text('Sign Out'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.error,
                side: const BorderSide(color: AppColors.error),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _BadgesGrid extends StatelessWidget {
  const _BadgesGrid({required this.badges});

  final List<String> badges;

  static const Map<String, (String, String)> _badgeInfo = {
    'pioneer': ('🌟', 'Pioneer'),
    'cyclist': ('🚲', 'Cyclist'),
    'veggie': ('🥗', 'Veggie'),
    'saver': ('⚡', 'Saver'),
    'sharer': ('🤝', 'Sharer'),
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: badges.map((badge) {
        final info = _badgeInfo[badge] ?? ('🏅', badge);
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: AppColors.surfaceVariant,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(info.$1, style: const TextStyle(fontSize: 28)),
              const SizedBox(height: 4),
              Text(
                info.$2,
                style: theme.textTheme.labelSmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class _SettingsList extends StatelessWidget {
  const _SettingsList({required this.context});

  final BuildContext context;

  static const _screens = [
    NotificationsSettingsScreen(),
    PrivacySettingsScreen(),
    AppearanceSettingsScreen(),
    HelpSupportScreen(),
    AboutScreen(),
  ];

  @override
  Widget build(BuildContext _) {
    const items = [
      (Icons.notifications_outlined, 'Notifications'),
      (Icons.privacy_tip_outlined, 'Privacy'),
      (Icons.palette_outlined, 'Appearance'),
      (Icons.help_outline, 'Help & Support'),
      (Icons.info_outline, 'About EcoQadam'),
    ];

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: List.generate(items.length, (i) {
          final (icon, label) = items[i];
          return Column(
            children: [
              ListTile(
                leading: Icon(icon, color: AppColors.textSecondary),
                title: Text(
                  label,
                  style: Theme.of(context).textTheme.titleMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: const Icon(
                  Icons.chevron_right,
                  color: AppColors.textSecondary,
                ),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => _screens[i]),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              if (i < items.length - 1)
                const Divider(indent: 56, endIndent: 0, height: 1),
            ],
          );
        }),
      ),
    );
  }
}
