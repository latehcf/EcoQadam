import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';

class PrivacySettingsScreen extends StatefulWidget {
  const PrivacySettingsScreen({super.key});

  @override
  State<PrivacySettingsScreen> createState() => _PrivacySettingsScreenState();
}

class _PrivacySettingsScreenState extends State<PrivacySettingsScreen> {
  bool _showOnLeaderboard = true;
  bool _shareActivities = false;
  bool _showProfile = true;
  String _dataUsage = 'analytics';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Privacy')),
      body: ListView(
        physics: const ClampingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        children: [
          Text('Visibility', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          _buildSwitch('Show on leaderboard',
              'Other users can see your rank', _showOnLeaderboard, (v) {
            setState(() => _showOnLeaderboard = v);
          }),
          const Divider(height: 1),
          _buildSwitch(
              'Public profile', 'Allow others to view your profile', _showProfile,
              (v) {
            setState(() => _showProfile = v);
          }),
          const Divider(height: 1),
          _buildSwitch('Share activities',
              'Show your activities in community feed', _shareActivities, (v) {
            setState(() => _shareActivities = v);
          }),
          const SizedBox(height: 24),
          Text('Data', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          RadioGroup<String>(
            groupValue: _dataUsage,
            onChanged: (v) => setState(() => _dataUsage = v ?? _dataUsage),
            child: Column(
              children: [
                RadioListTile<String>(
                  title: const Text('Analytics only'),
                  value: 'analytics',
                  activeColor: AppColors.primary,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 4),
                ),
                RadioListTile<String>(
                  title: const Text('Analytics & personalization'),
                  value: 'personalized',
                  activeColor: AppColors.primary,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 4),
                ),
                RadioListTile<String>(
                  title: const Text('Minimal data'),
                  value: 'minimal',
                  activeColor: AppColors.primary,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 4),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          OutlinedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Data export requested')),
              );
            },
            icon: const Icon(Icons.download_outlined),
            label: const Text('Export My Data'),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () {
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Delete Account'),
                  content: const Text(
                      'This action is irreversible. All your data will be permanently deleted.'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: const Text('Delete',
                          style: TextStyle(color: AppColors.error)),
                    ),
                  ],
                ),
              );
            },
            icon: const Icon(Icons.delete_outline, color: AppColors.error),
            label: const Text('Delete Account',
                style: TextStyle(color: AppColors.error)),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSwitch(
      String title, String subtitle, bool value, ValueChanged<bool> onChanged) {
    return SwitchListTile(
      title: Text(title),
      subtitle: Text(subtitle),
      value: value,
      onChanged: onChanged,
      activeTrackColor: AppColors.primaryLight,
      inactiveTrackColor: AppColors.surfaceVariant,
      contentPadding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
    );
  }

}
