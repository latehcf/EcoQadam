import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';

class AppearanceSettingsScreen extends StatefulWidget {
  const AppearanceSettingsScreen({super.key});

  @override
  State<AppearanceSettingsScreen> createState() =>
      _AppearanceSettingsScreenState();
}

class _AppearanceSettingsScreenState extends State<AppearanceSettingsScreen> {
  String _theme = 'light';
  double _fontSize = 1.0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Appearance')),
      body: ListView(
        physics: const ClampingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        children: [
          Text('Theme', style: theme.textTheme.titleMedium),
          const SizedBox(height: 12),
          Row(
            children: [
              _ThemeOption(
                label: 'Light',
                icon: Icons.light_mode_outlined,
                isSelected: _theme == 'light',
                onTap: () => setState(() => _theme = 'light'),
              ),
              const SizedBox(width: 12),
              _ThemeOption(
                label: 'Dark',
                icon: Icons.dark_mode_outlined,
                isSelected: _theme == 'dark',
                onTap: () => setState(() => _theme = 'dark'),
              ),
              const SizedBox(width: 12),
              _ThemeOption(
                label: 'System',
                icon: Icons.settings_brightness_outlined,
                isSelected: _theme == 'system',
                onTap: () => setState(() => _theme = 'system'),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text('Font Size', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          Row(
            children: [
              const Text('A', style: TextStyle(fontSize: 12)),
              Expanded(
                child: Slider(
                  value: _fontSize,
                  min: 0.8,
                  max: 1.4,
                  divisions: 6,
                  activeColor: AppColors.primary,
                  inactiveColor: AppColors.primaryLighter,
                  label: '${(_fontSize * 100).toInt()}%',
                  onChanged: (v) => setState(() => _fontSize = v),
                ),
              ),
              const Text('A', style: TextStyle(fontSize: 22)),
            ],
          ),
          Center(
            child: Text(
              'Preview text',
              style: TextStyle(fontSize: 16 * _fontSize),
            ),
          ),
          const SizedBox(height: 24),
          Text('App Icon', style: theme.textTheme.titleMedium),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surfaceVariant,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.eco, color: Colors.white),
                ),
                const SizedBox(width: 16),
                Text('Default', style: theme.textTheme.bodyLarge),
                const Spacer(),
                const Icon(Icons.check_circle, color: AppColors.primary),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ThemeOption extends StatelessWidget {
  const _ThemeOption({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : AppColors.surfaceVariant,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? AppColors.primary : AppColors.cardBorder,
            ),
          ),
          child: Column(
            children: [
              Icon(
                icon,
                color: isSelected ? Colors.white : AppColors.textSecondary,
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: TextStyle(
                  color: isSelected ? Colors.white : AppColors.textSecondary,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
