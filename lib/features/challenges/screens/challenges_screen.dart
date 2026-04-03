import 'package:flutter/material.dart';
import '../../../core/data/mock_data.dart';
import '../../../core/models/challenge_model.dart';
import '../../../core/theme/colors.dart';
import '../../../shared/widgets/empty_state.dart';
import '../widgets/challenge_card.dart';

class ChallengesScreen extends StatefulWidget {
  const ChallengesScreen({super.key});

  @override
  State<ChallengesScreen> createState() => _ChallengesScreenState();
}

class _ChallengesScreenState extends State<ChallengesScreen> {
  int _filterIndex = 0;
  static const _filters = ['All', 'Active', 'Completed', 'Locked'];

  List<ChallengeModel> get _filtered {
    final all = MockData.challenges;
    switch (_filterIndex) {
      case 1:
        return all.where((c) => c.status == ChallengeStatus.active).toList();
      case 2:
        return all.where((c) => c.status == ChallengeStatus.completed).toList();
      case 3:
        return all.where((c) => c.status == ChallengeStatus.locked).toList();
      default:
        return all;
    }
  }

  @override
  Widget build(BuildContext context) {
    final challenges = _filtered;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Challenges'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: _ChallengesSummaryBadge(),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Filter chips
            SizedBox(
              height: 48,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: _filters.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, i) => FilterChip(
                  label: Text(_filters[i]),
                  selected: _filterIndex == i,
                  onSelected: (_) => setState(() => _filterIndex = i),
                  selectedColor: AppColors.primaryLighter.withValues(alpha: 0.4),
                  checkmarkColor: AppColors.primary,
                ),
              ),
            ),
            const SizedBox(height: 4),
            // Challenge list
            Expanded(
              child: challenges.isEmpty
                  ? const EmptyState(
                      emoji: '🏆',
                      title: 'No challenges here',
                      subtitle: 'Try a different filter to find challenges',
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                      itemCount: challenges.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (context, i) =>
                          ChallengeCard(challenge: challenges[i]),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChallengesSummaryBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final active = MockData.challenges
        .where((c) => c.status == ChallengeStatus.active)
        .length;
    return Container(
      constraints: const BoxConstraints(minWidth: 32),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.accent.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        '$active active',
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: AppColors.accent,
              fontWeight: FontWeight.w600,
            ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
