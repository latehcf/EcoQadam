import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';

class CarbonBarChart extends StatelessWidget {
  const CarbonBarChart({
    super.key,
    required this.data,
    required this.labels,
    this.maxValue,
  });

  final List<double> data;
  final List<String> labels;
  final double? maxValue;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final max = maxValue ?? (data.isEmpty ? 1 : data.reduce((a, b) => a > b ? a : b));

    return Column(
      children: [
        SizedBox(
          height: 140,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(data.length, (i) {
              final ratio = max > 0 ? (data[i] / max).clamp(0.0, 1.0) : 0.0;
              final isHighest = data[i] == max;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        data[i].toStringAsFixed(1),
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: isHighest
                              ? AppColors.primary
                              : AppColors.textSecondary,
                          fontWeight: isHighest
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        height: 100 * ratio,
                        decoration: BoxDecoration(
                          color: isHighest
                              ? AppColors.primary
                              : AppColors.primaryLighter.withValues(alpha: 0.5),
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(6),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: List.generate(labels.length, (i) => Expanded(
            child: Text(
              labels[i],
              style: theme.textTheme.labelSmall?.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          )),
        ),
      ],
    );
  }
}

class CategoryBreakdownChart extends StatelessWidget {
  const CategoryBreakdownChart({
    super.key,
    required this.data,
  });

  final Map<String, (double, String, Color)> data;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: data.entries.map((entry) {
        final (percent, emoji, color) = entry.value;
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 16)),
              const SizedBox(width: 10),
              Flexible(
                flex: 2,
                child: Text(
                  entry.key,
                  style: theme.textTheme.bodyMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 3,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: percent,
                    backgroundColor: AppColors.divider,
                    valueColor: AlwaysStoppedAnimation(color),
                    minHeight: 8,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              SizedBox(
                width: 36,
                child: Text(
                  '${(percent * 100).toInt()}%',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: color,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.right,
                  maxLines: 1,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
