import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

/// Spending-breakdown donut: one ring segment per category, ordered by
/// spend descending (categorical color follows category identity, not
/// rank) with a 2px surface gap between adjacent segments and the total
/// spend as the center label.
class SpendDonut extends StatelessWidget {
  final List<MapEntry<Color, double>> segments;
  final String centerLabel;
  final String centerValue;
  final double size;

  const SpendDonut({
    super.key,
    required this.segments,
    required this.centerLabel,
    required this.centerValue,
    this.size = 96,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size(size, size),
            painter: _DonutPainter(
              segments: segments,
              trackColor: c.surfaceAlt,
            ),
          ),
          Container(
            width: size * 0.645,
            height: size * 0.645,
            decoration: BoxDecoration(color: c.surface, shape: BoxShape.circle),
            alignment: Alignment.center,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  centerLabel,
                  style: bodyFont(size: size * 0.094, color: c.sub),
                ),
                Text(
                  centerValue,
                  style: headFont(size: size * 0.125, color: c.ink),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DonutPainter extends CustomPainter {
  final List<MapEntry<Color, double>> segments;
  final Color trackColor;

  _DonutPainter({required this.segments, required this.trackColor});

  @override
  void paint(Canvas canvas, Size size) {
    final total = segments.fold<double>(0, (a, e) => a + e.value);
    final rect = Offset.zero & size;
    final strokeWidth = size.width * 0.185;
    final radius = (size.width - strokeWidth) / 2;
    final arcRect = Rect.fromCircle(center: rect.center, radius: radius);

    if (total <= 0) {
      final paint = Paint()
        ..color = trackColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth;
      canvas.drawCircle(rect.center, radius, paint);
      return;
    }

    const gapRadians = 0.045;
    double startAngle = -math.pi / 2;
    for (final seg in segments) {
      final sweep = seg.value / total * 2 * math.pi;
      final paint = Paint()
        ..color = seg.key
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.butt;
      final drawSweep = (sweep - gapRadians).clamp(0.0, sweep);
      final pad = (sweep - drawSweep) / 2;
      canvas.drawArc(arcRect, startAngle + pad, drawSweep, false, paint);
      startAngle += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant _DonutPainter oldDelegate) =>
      oldDelegate.segments != segments || oldDelegate.trackColor != trackColor;
}
