import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';

class NotificationsSettingsScreen extends StatefulWidget {
  const NotificationsSettingsScreen({super.key});

  @override
  State<NotificationsSettingsScreen> createState() =>
      _NotificationsSettingsScreenState();
}

class _NotificationsSettingsScreenState
    extends State<NotificationsSettingsScreen> {
  bool _dailyReminder = true;
  bool _challengeUpdates = true;
  bool _weeklyReport = false;
  bool _leaderboardChanges = false;
  bool _ecoTips = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: ListView(
        physics: const ClampingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        children: [
          Text('Activity Reminders', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          _buildTile('Daily activity reminder',
              'Get reminded to log your eco activities', _dailyReminder, (v) {
            setState(() => _dailyReminder = v);
          }),
          const Divider(height: 1),
          _buildTile('Eco tips', 'Receive daily sustainability tips', _ecoTips,
              (v) {
            setState(() => _ecoTips = v);
          }),
          const SizedBox(height: 24),
          Text('Social', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          _buildTile('Challenge updates',
              'Notifications about challenge progress', _challengeUpdates, (v) {
            setState(() => _challengeUpdates = v);
          }),
          const Divider(height: 1),
          _buildTile('Leaderboard changes', 'When your rank changes',
              _leaderboardChanges, (v) {
            setState(() => _leaderboardChanges = v);
          }),
          const SizedBox(height: 24),
          Text('Reports', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          _buildTile('Weekly report',
              'Summary of your weekly eco impact', _weeklyReport, (v) {
            setState(() => _weeklyReport = v);
          }),
        ],
      ),
    );
  }

  Widget _buildTile(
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
