import 'package:flutter/material.dart';

import '../models/news_category.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({
    super.key,
    required this.category,
    required this.onTap,
  });

  final NewsCategory category;
  final VoidCallback onTap;

  static IconData _iconFor(NewsCategory c) {
    switch (c) {
      case NewsCategory.technology:
        return Icons.memory_rounded;
      case NewsCategory.business:
        return Icons.business_center_rounded;
      case NewsCategory.sports:
        return Icons.sports_soccer_rounded;
      case NewsCategory.health:
        return Icons.favorite_rounded;
      case NewsCategory.science:
        return Icons.science_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.surfaceContainerHighest.withOpacity(0.65),
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(_iconFor(category), color: scheme.primary, size: 28),
              const Spacer(),
              Text(
                category.displayName,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
