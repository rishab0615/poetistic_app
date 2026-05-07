import 'package:flutter/material.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';

class FeedHeader extends StatelessWidget {
  const FeedHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: AppTheme.gold.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: AppTheme.gold.withValues(alpha: 0.24)),
          ),
          child: Text(
            'Curated daily',
            style: textTheme.labelLarge?.copyWith(color: AppTheme.gold),
          ),
        ),
        const SizedBox(height: 18),
        Text(AppConstants.feedSubtitle, style: textTheme.displaySmall),
        const SizedBox(height: 12),
        Text(
          'Read five luminous pieces selected for slow scrolling, late trains, and quiet rooms.',
          style: textTheme.bodyMedium?.copyWith(
            color: AppTheme.muted,
            fontSize: 15,
          ),
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            _MetricPill(
              icon: Icons.local_fire_department_rounded,
              label: 'Today',
              value: '5 poems',
              color: AppTheme.wine,
            ),
            const SizedBox(width: 10),
            _MetricPill(
              icon: Icons.schedule_rounded,
              label: 'Pace',
              value: '14 min',
              color: AppTheme.teal,
            ),
          ],
        ),
      ],
    );
  }
}

class _MetricPill extends StatelessWidget {
  const _MetricPill({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppTheme.surface.withValues(alpha: 0.86),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withValues(alpha: 0.07)),
        ),
        child: Row(
          children: [
            Container(
              height: 34,
              width: 34,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.16),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 19),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.labelLarge,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    label,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodyMedium?.copyWith(fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
