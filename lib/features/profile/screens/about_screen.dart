import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('About EcoQadam')),
      body: ListView(
        physics: const ClampingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 16),
          Center(
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(Icons.eco, color: Colors.white, size: 44),
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Text(
              'EcoQadam',
              style: theme.textTheme.headlineMedium?.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Center(
            child: Text(
              'Version 1.0.0',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
          const SizedBox(height: 32),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surfaceVariant,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              'EcoQadam helps you monitor and reduce your carbon footprint '
              'through daily activity tracking, challenges, and personalized '
              'AI-powered tips. Together, we can make a positive impact on '
              'our planet.',
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 24),
          _InfoRow(label: 'Developer', value: 'EcoQadam Team'),
          _InfoRow(label: 'Framework', value: 'Flutter'),
          _InfoRow(label: 'License', value: 'MIT'),
          const SizedBox(height: 24),
          Text('Acknowledgements', style: theme.textTheme.titleMedium),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surfaceVariant,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _AckRow(name: 'Flutter', desc: 'UI framework'),
                const Divider(height: 16),
                _AckRow(name: 'GoRouter', desc: 'Navigation'),
                const Divider(height: 16),
                _AckRow(name: 'Groq API', desc: 'AI assistant'),
                const Divider(height: 16),
                _AckRow(name: 'Material 3', desc: 'Design system'),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Center(
            child: Text(
              'Made with \u2764 for the planet',
              style: theme.textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Text(label, style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppColors.textSecondary,
          )),
          const Spacer(),
          Text(value, style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
          )),
        ],
      ),
    );
  }
}

class _AckRow extends StatelessWidget {
  const _AckRow({required this.name, required this.desc});
  final String name;
  final String desc;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(name, style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.w600,
        )),
        const Spacer(),
        Text(desc, style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: AppColors.textSecondary,
        )),
      ],
    );
  }
}
