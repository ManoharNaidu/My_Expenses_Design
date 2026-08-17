import 'package:flutter/material.dart';

import '../models/category.dart';

/// Rounded soft-fill icon badge used for category icons throughout the app
/// (transaction rows, budget cards, category pickers).
class CategoryBadge extends StatelessWidget {
  final String categoryKey;
  final double size;

  const CategoryBadge({super.key, required this.categoryKey, this.size = 38});

  @override
  Widget build(BuildContext context) {
    final cat = categoryFor(categoryKey);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: cat.color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(size * 0.32),
      ),
      alignment: Alignment.center,
      child: Icon(cat.icon, size: size * 0.5, color: cat.color),
    );
  }
}
