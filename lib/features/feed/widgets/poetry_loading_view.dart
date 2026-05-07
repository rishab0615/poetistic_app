import 'package:flutter/material.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';

class PoetryLoadingView extends StatelessWidget {
  const PoetryLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AppConstants.maxContentWidth,
        ),
        child: ListView.separated(
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 36, 20, 28),
          itemCount: 4,
          separatorBuilder: (_, _) => const SizedBox(height: 18),
          itemBuilder: (context, index) {
            if (index == 0) {
              return const _HeaderSkeleton();
            }
            return _PoemCardSkeleton(index: index);
          },
        ),
      ),
    );
  }
}

class _HeaderSkeleton extends StatelessWidget {
  const _HeaderSkeleton();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SkeletonLine(width: 118, height: 30, radius: 999),
        SizedBox(height: 18),
        _SkeletonLine(width: double.infinity, height: 40, radius: 18),
        SizedBox(height: 10),
        _SkeletonLine(width: 240, height: 18, radius: 10),
        SizedBox(height: 16),
      ],
    );
  }
}

class _PoemCardSkeleton extends StatelessWidget {
  const _PoemCardSkeleton({required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    final color = [AppTheme.gold, AppTheme.teal, AppTheme.wine][index % 3];

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppTheme.surface.withValues(alpha: 0.86),
        borderRadius: BorderRadius.circular(AppConstants.cardRadius),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SkeletonLine(width: 180, height: 28, color: color),
          const SizedBox(height: 12),
          const _SkeletonLine(width: 112, height: 14),
          const SizedBox(height: 30),
          const _SkeletonLine(width: double.infinity, height: 16),
          const SizedBox(height: 12),
          const _SkeletonLine(width: double.infinity, height: 16),
          const SizedBox(height: 12),
          const _SkeletonLine(width: 260, height: 16),
          const SizedBox(height: 24),
          const _SkeletonLine(width: 92, height: 18),
        ],
      ),
    );
  }
}

class _SkeletonLine extends StatelessWidget {
  const _SkeletonLine({
    required this.width,
    required this.height,
    this.radius = 12,
    this.color,
  });

  final double width;
  final double height;
  final double radius;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeInOut,
      tween: Tween<double>(begin: 0.35, end: 0.72),
      builder: (context, value, child) {
        return Opacity(opacity: value, child: child);
      },
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: (color ?? Colors.white).withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
    );
  }
}
