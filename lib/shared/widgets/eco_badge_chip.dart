import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';

class EcoBadgeChip extends StatelessWidget {
  const EcoBadgeChip({
    super.key,
    required this.label,
    this.emoji,
    this.color,
    this.small = false,
  });

  final String label;
  final String? emoji;
  final Color? color;
  final bool small;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bgColor = (color ?? AppColors.primary).withValues(alpha: 0.12);
    final textColor = color ?? AppColors.primary;

    return Container(
      constraints: BoxConstraints(minHeight: small ? 24 : 28),
      padding: EdgeInsets.symmetric(
        horizontal: small ? 8 : 12,
        vertical: small ? 4 : 6,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppColors.primary == textColor ? 20 : 8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (emoji != null) ...[
            Text(emoji!, style: TextStyle(fontSize: small ? 12 : 14)),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: (small
                    ? theme.textTheme.labelSmall
                    : theme.textTheme.labelMedium)
                ?.copyWith(color: textColor),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
