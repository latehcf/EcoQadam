import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/colors.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: const Text('Terms & Privacy Policy'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  Text('Terms of Service', style: theme.textTheme.headlineSmall),
                  const SizedBox(height: 8),
                  Text(
                    'Last updated: March 2026',
                    style: theme.textTheme.bodySmall,
                  ),
                  const SizedBox(height: 24),
                  _TermsSection(
                    title: '1. Acceptance of Terms',
                    body:
                        'By accessing and using EcoQadam, you accept and agree to be bound by these Terms of Service. If you do not agree to these terms, please do not use the application.',
                  ),
                  _TermsSection(
                    title: '2. Data Collection',
                    body:
                        'EcoQadam collects activity data you voluntarily submit to calculate your carbon footprint and eco score. We do not sell your personal data to third parties.',
                  ),
                  _TermsSection(
                    title: '3. User Content',
                    body:
                        'You retain ownership of all data you submit. By submitting data, you grant EcoQadam a license to use this data to provide and improve our services.',
                  ),
                  _TermsSection(
                    title: '4. Carbon Calculations',
                    body:
                        'Carbon footprint calculations are estimates based on publicly available emission factors. They are for informational purposes and should not be used for official reporting.',
                  ),
                  _TermsSection(
                    title: '5. Account Security',
                    body:
                        'You are responsible for maintaining the security of your account credentials. Please notify us immediately of any unauthorized access.',
                  ),
                  const Divider(height: 40),
                  Text('Privacy Policy', style: theme.textTheme.headlineSmall),
                  const SizedBox(height: 16),
                  _TermsSection(
                    title: 'Information We Collect',
                    body:
                        'We collect information you provide directly: name, email, and eco activity logs. We also collect usage data to improve the app experience.',
                  ),
                  _TermsSection(
                    title: 'How We Use Your Information',
                    body:
                        'Your data is used to personalize your eco journey, calculate statistics, and power the leaderboard features with anonymized comparisons.',
                  ),
                  _TermsSection(
                    title: 'Data Retention',
                    body:
                        'Your data is retained for as long as your account is active. You may request deletion of your account and associated data at any time from your profile settings.',
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceVariant,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'For questions about these terms, contact us at privacy@ecoqadam.app',
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => context.pop(),
                  child: const Text('I Understand'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TermsSection extends StatelessWidget {
  const _TermsSection({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: theme.textTheme.titleMedium),
          const SizedBox(height: 6),
          Text(body, style: theme.textTheme.bodyMedium),
        ],
      ),
    );
  }
}
