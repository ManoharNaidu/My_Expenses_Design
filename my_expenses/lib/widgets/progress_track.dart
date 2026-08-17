import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class ProgressTrack extends StatelessWidget {
  final double pct; // 0-100
  final Color fillColor;
  final double height;

  const ProgressTrack({
    super.key,
    required this.pct,
    required this.fillColor,
    this.height = 8,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return ClipRRect(
      borderRadius: BorderRadius.circular(height / 2),
      child: Container(
        height: height,
        color: c.surfaceAlt,
        alignment: Alignment.centerLeft,
        child: FractionallySizedBox(
          widthFactor: (pct / 100).clamp(0, 1),
          child: Container(color: fillColor),
        ),
      ),
    );
  }
}
