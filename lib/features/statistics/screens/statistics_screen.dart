import 'package:flutter/material.dart';
import '../../../core/data/mock_data.dart';
import '../../../core/theme/colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/section_header.dart';
import '../widgets/carbon_chart.dart';
import '../widgets/stat_card.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
  int _periodIndex = 0;
  static const _periods = ['Week', 'Month', 'Year'];

  List<double> get _chartData =>
      _periodIndex == 0 ? MockData.weeklyCarbonData : MockData.monthlyCarbonData;

  List<String> get _chartLabels {
    if (_periodIndex == 0) {
      return ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    }
    return ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final user = MockData.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Statistics'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Period selector
            Container(
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.surfaceVariant,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: List.generate(_periods.length, (i) {
                  final selected = _periodIndex == i;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _periodIndex = i),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        margin: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: selected ? AppColors.surface : Colors.transparent,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: selected
                              ? [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.06),
                                    blurRadius: 4,
                                    offset: const Offset(0, 1),
                                  )
                                ]
                              : null,
                        ),
                        child: Center(
                          child: Text(
                            _periods[i],
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: selected
                                  ? AppColors.primary
                                  : AppColors.textSecondary,
                              fontWeight: selected
                                  ? FontWeight.w600
                                  : FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 20),

            // Summary stat cards
            LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth >= 600;
                final cards = [
                  StatCard(
                    emoji: '☁️',
                    title: 'CO₂ Saved',
                    value: Formatters.formatCarbon(user.carbonSaved),
                    subtitle: 'total this year',
                    color: AppColors.accentBlue,
                    trend: '+12%',
                  ),
                  StatCard(
                    emoji: '🌱',
                    title: 'Eco Points',
                    value: Formatters.formatPoints(user.ecoPoints),
                    subtitle: 'total earned',
                    color: AppColors.primary,
                    trend: '+8%',
                  ),
                  StatCard(
                    emoji: '✅',
                    title: 'Activities',
                    value: '${user.activitiesCount}',
                    subtitle: 'actions logged',
                    color: AppColors.success,
                    trend: '+5',
                  ),
                  StatCard(
                    emoji: '🔥',
                    title: 'Best Streak',
                    value: '${user.streakDays}d',
                    subtitle: 'days in a row',
                    color: AppColors.accent,
                  ),
                ];
                if (isWide) {
                  return Row(
                    children: cards
                        .map((c) => Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(right: 10),
                                child: c,
                              ),
                            ))
                        .toList(),
                  );
                }
                return Column(
                  children: [
                    Row(
                      children: [
                        Expanded(child: cards[0]),
                        const SizedBox(width: 10),
                        Expanded(child: cards[1]),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(child: cards[2]),
                        const SizedBox(width: 10),
                        Expanded(child: cards[3]),
                      ],
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 24),
            // Carbon chart
            const SectionHeader(title: 'Carbon Saved (kg CO₂)'),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.cardBorder),
              ),
              child: CarbonBarChart(
                data: _chartData,
                labels: _chartLabels,
              ),
            ),

            const SizedBox(height: 24),
            // Category breakdown
            const SectionHeader(title: 'Activity Breakdown'),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.cardBorder),
              ),
              child: CategoryBreakdownChart(
                data: {
                  'Transport': (0.35, '🚲', AppColors.primary),
                  'Food': (0.25, '🥗', AppColors.primaryLight),
                  'Energy': (0.18, '⚡', AppColors.accentBlue),
                  'Waste': (0.12, '♻️', AppColors.accent),
                  'Water': (0.06, '💧', const Color(0xFF64B5F6)),
                  'Shopping': (0.04, '🛍️', const Color(0xFFBA68C8)),
                },
              ),
            ),

            const SizedBox(height: 24),
            // Milestones
            const SectionHeader(title: 'Milestones'),
            const SizedBox(height: 12),
            _MilestonesList(carbonSaved: user.carbonSaved),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _MilestonesList extends StatelessWidget {
  const _MilestonesList({required this.carbonSaved});

  final double carbonSaved;

  @override
  Widget build(BuildContext context) {
    final milestones = [
      (true, '🌱', '10 kg CO₂ saved', 'Eco Seedling'),
      (true, '🌿', '25 kg CO₂ saved', 'Green Grower'),
      (carbonSaved >= 50, '🌳', '50 kg CO₂ saved', 'Tree Guardian'),
      (carbonSaved >= 100, '🌍', '100 kg CO₂ saved', 'Earth Defender'),
      (false, '⭐', '250 kg CO₂ saved', 'Eco Legend'),
    ];

    return Column(
      children: milestones.map((m) {
        final (achieved, emoji, title, badge) = m;
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            tileColor: achieved ? AppColors.surface : AppColors.surfaceVariant,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(
                color: achieved ? AppColors.cardBorder : AppColors.divider,
              ),
            ),
            leading: Text(
              emoji,
              style: TextStyle(
                fontSize: 24,
                color: achieved ? null : Colors.transparent,
              ),
            ),
            title: Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: achieved
                        ? AppColors.textPrimary
                        : AppColors.textSecondary,
                  ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Text(
              badge,
              style: Theme.of(context).textTheme.bodySmall,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: Icon(
              achieved ? Icons.check_circle : Icons.lock_outline,
              color: achieved ? AppColors.success : AppColors.textHint,
              size: 20,
            ),
          ),
        );
      }).toList(),
    );
  }
}
