import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/data/mock_data.dart';
import '../../../core/navigation/app_router.dart';
import '../../../core/theme/colors.dart';
import '../../../shared/widgets/activity_card.dart';
import '../../../shared/widgets/section_header.dart';
import '../widgets/eco_score_header.dart';
import '../widgets/today_stats_row.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final user = MockData.currentUser;
    final activities = MockData.activities.take(4).toList();

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Good morning,',
                          style: theme.textTheme.bodyMedium,
                        ),
                        Text(
                          user.name.split(' ').first,
                          style: theme.textTheme.headlineMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => context.push(AppRouter.calculator),
                    icon: const Icon(Icons.calculate_outlined),
                    tooltip: 'Carbon Calculator',
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    onPressed: () => context.push(AppRouter.aiTips),
                    icon: const Icon(Icons.psychology_outlined),
                    tooltip: 'AI Eco Tips',
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.primaryLight,
                      foregroundColor: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.notifications_outlined),
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.surface,
                      side: const BorderSide(color: AppColors.cardBorder),
                    ),
                  ),
                ],
              ),
            ),
            // Scrollable content
            Expanded(
              child: ListView(
                physics: const ClampingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                children: [
                  const EcoScoreHeader(),
                  const SizedBox(height: 20),
                  const TodayStatsRow(),
                  const SizedBox(height: 24),
                  SectionHeader(
                    title: 'Recent Activities',
                    actionLabel: 'See all',
                    onAction: () {},
                  ),
                  const SizedBox(height: 12),
                  ...activities.map(
                    (a) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: ActivityCard(activity: a),
                    ),
                  ),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(AppRouter.addActivity),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text(
          'Log Activity',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
