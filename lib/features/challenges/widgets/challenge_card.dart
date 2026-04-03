import 'package:flutter/material.dart';
import '../../../core/models/challenge_model.dart';
import '../../../core/theme/colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../shared/widgets/eco_badge_chip.dart';

class ChallengeCard extends StatelessWidget {
  const ChallengeCard({
    super.key,
    required this.challenge,
    this.onTap,
  });

  final ChallengeModel challenge;
  final VoidCallback? onTap;

  Color get _difficultyColor {
    switch (challenge.difficulty) {
      case ChallengeDifficulty.easy:
        return AppColors.difficultyEasy;
      case ChallengeDifficulty.medium:
        return AppColors.difficultyMedium;
      case ChallengeDifficulty.hard:
        return AppColors.difficultyHard;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLocked = challenge.isLocked;
    final isCompleted = challenge.isCompleted;

    return Opacity(
      opacity: isLocked ? 0.6 : 1.0,
      child: Card(
        child: InkWell(
          onTap: isLocked ? null : onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: isCompleted
                            ? AppColors.primaryLighter.withValues(alpha: 0.3)
                            : AppColors.surfaceVariant,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: isLocked
                            ? const Icon(Icons.lock_outline,
                                color: AppColors.textSecondary)
                            : Text(
                                challenge.emoji,
                                style: const TextStyle(fontSize: 24),
                              ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            challenge.title,
                            style: theme.textTheme.titleMedium,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            challenge.description,
                            style: theme.textTheme.bodySmall,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.stars_rounded,
                                size: 14, color: AppColors.accent),
                            const SizedBox(width: 2),
                            Text(
                              '${challenge.rewardPoints}',
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: AppColors.accent,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        EcoBadgeChip(
                          label: challenge.difficulty.label,
                          color: _difficultyColor,
                          small: true,
                        ),
                      ],
                    ),
                  ],
                ),
                if (!isLocked && !isCompleted) ...[
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: challenge.progress,
                            backgroundColor: AppColors.divider,
                            valueColor: const AlwaysStoppedAnimation(
                                AppColors.primary),
                            minHeight: 6,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        '${challenge.currentValue}/${challenge.targetValue}',
                        style: theme.textTheme.labelSmall,
                      ),
                    ],
                  ),
                  if (challenge.deadline != null) ...[
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.schedule,
                            size: 12, color: AppColors.textSecondary),
                        const SizedBox(width: 4),
                        Text(
                          Formatters.formatDaysLeft(challenge.deadline!),
                          style: theme.textTheme.labelSmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ],
                ],
                if (isCompleted) ...[
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.check_circle,
                          size: 16, color: AppColors.success),
                      const SizedBox(width: 6),
                      Text(
                        'Completed! +${challenge.rewardPoints} pts earned',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: AppColors.success,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
