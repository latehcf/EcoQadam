import 'package:flutter/material.dart';
import '../../../core/data/mock_data.dart';
import '../../../core/models/user_model.dart';
import '../../../core/theme/colors.dart';
import '../../../core/utils/formatters.dart';
import '../widgets/leaderboard_row.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  int _periodIndex = 0;
  static const _periods = ['This Week', 'This Month', 'All Time'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final entries = MockData.leaderboard;
    final top3 = entries.take(3).toList();
    final rest = entries.skip(3).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Leaderboard'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Period selector
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: List.generate(_periods.length, (i) {
                  final selected = _periodIndex == i;
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        right: i < _periods.length - 1 ? 8 : 0,
                      ),
                      child: GestureDetector(
                        onTap: () => setState(() => _periodIndex = i),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          height: 36,
                          decoration: BoxDecoration(
                            color: selected
                                ? AppColors.primary
                                : AppColors.surfaceVariant,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Center(
                            child: Text(
                              _periods[i],
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: selected
                                    ? Colors.white
                                    : AppColors.textSecondary,
                                fontWeight: selected
                                    ? FontWeight.w600
                                    : FontWeight.w500,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 16),
            // Top 3 podium
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: _PodiumRow(top3: top3),
            ),
            const SizedBox(height: 16),
            const Divider(indent: 16, endIndent: 16),
            const SizedBox(height: 8),
            // Rest of the list
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                itemCount: rest.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (context, i) =>
                    LeaderboardRow(entry: rest[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PodiumRow extends StatelessWidget {
  const _PodiumRow({required this.top3});

  final List<LeaderboardEntry> top3;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (top3.isEmpty) return const SizedBox.shrink();

    // Order: 2nd, 1st, 3rd
    final order = [
      if (top3.length > 1) top3[1],
      top3[0],
      if (top3.length > 2) top3[2],
    ];
    final heights = top3.length > 2
        ? [80.0, 100.0, 68.0]
        : [80.0, 100.0];
    final podiumColors = [
      const Color(0xFFC0C0C0),
      const Color(0xFFFFD700),
      const Color(0xFFCD7F32),
    ];

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: List.generate(order.length, (i) {
        final entry = order[i];
        return Expanded(
          child: Column(
            children: [
              Text(entry.emoji, style: const TextStyle(fontSize: 28)),
              const SizedBox(height: 4),
              Text(
                entry.name.split(' ').first,
                style: theme.textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
              Text(
                Formatters.formatPoints(entry.points),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Container(
                height: heights[i],
                decoration: BoxDecoration(
                  color: podiumColors[i].withValues(alpha: 0.2),
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(8),
                  ),
                  border: Border.all(
                    color: podiumColors[i].withValues(alpha: 0.5),
                  ),
                ),
                child: Center(
                  child: Text(
                    '${entry.rank}',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: podiumColors[i],
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
