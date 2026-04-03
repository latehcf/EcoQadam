import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  static const _faq = [
    (
      'How are eco points calculated?',
      'Points are awarded based on the environmental impact of each activity. '
          'Transport activities earn 50 pts, food choices 30 pts, energy savings 40 pts, '
          'waste reduction 35 pts, water conservation 25 pts, and eco shopping 20 pts.'
    ),
    (
      'How does the carbon calculator work?',
      'The calculator estimates your monthly CO\u2082 emissions based on your '
          'transportation, energy use, waste, water consumption, and diet. '
          'It uses standard emission factors to provide an approximation.'
    ),
    (
      'What are challenges?',
      'Challenges are time-limited goals that encourage sustainable habits. '
          'Complete them to earn bonus eco points and badges.'
    ),
    (
      'How does the leaderboard work?',
      'The leaderboard ranks users by their total eco points. '
          'Your rank updates weekly based on your activity.'
    ),
    (
      'Can I reset my data?',
      'You can export or delete your data from Settings > Privacy. '
          'Note that account deletion is permanent and cannot be undone.'
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Help & Support')),
      body: ListView(
        physics: const ClampingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        children: [
          Text('FAQ', style: theme.textTheme.titleMedium),
          const SizedBox(height: 12),
          ..._faq.map((item) => _FaqTile(question: item.$1, answer: item.$2)),
          const SizedBox(height: 24),
          Text('Contact Us', style: theme.textTheme.titleMedium),
          const SizedBox(height: 12),
          _ContactTile(
            icon: Icons.email_outlined,
            title: 'Email',
            subtitle: 'support@ecoqadam.app',
            onTap: () {},
          ),
          const SizedBox(height: 8),
          _ContactTile(
            icon: Icons.chat_outlined,
            title: 'AI Assistant',
            subtitle: 'Ask EcoBot for help',
            onTap: () => Navigator.pop(context),
          ),
          const SizedBox(height: 24),
          Text('Report a Problem', style: theme.textTheme.titleMedium),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Thank you for your feedback!')),
              );
            },
            icon: const Icon(Icons.bug_report_outlined),
            label: const Text('Report Bug'),
          ),
        ],
      ),
    );
  }
}

class _FaqTile extends StatelessWidget {
  const _FaqTile({required this.question, required this.answer});
  final String question;
  final String answer;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: ExpansionTile(
        title: Text(
          question,
          style: Theme.of(context).textTheme.titleSmall,
        ),
        shape: const Border(),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: [
          Text(answer, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class _ContactTile extends StatelessWidget {
  const _ContactTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: ListTile(
        leading: Icon(icon, color: AppColors.primary),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
