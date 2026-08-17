import 'package:flutter/material.dart';

/// Semantic color tokens, ported 1:1 from the Claude Design source
/// (`renderVals()` in the .dc.html) so light/dark parity matches exactly.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  final Color bg;
  final Color surface;
  final Color surfaceAlt;
  final Color ink;
  final Color sub;
  final Color border;
  final Color primary;
  final Color primarySoft;
  final Color accent;
  final Color success;
  final Color danger;

  const AppColors({
    required this.bg,
    required this.surface,
    required this.surfaceAlt,
    required this.ink,
    required this.sub,
    required this.border,
    required this.primary,
    required this.primarySoft,
    required this.accent,
    required this.success,
    required this.danger,
  });

  static const light = AppColors(
    bg: Color(0xFFF5F4FB),
    surface: Color(0xFFFFFFFF),
    surfaceAlt: Color(0xFFF0EEFA),
    ink: Color(0xFF1E1B2E),
    sub: Color(0xFF726C8C),
    border: Color(0x141E1B2E),
    primary: Color(0xFF5B4FE0),
    primarySoft: Color(0x1A5B4FE0),
    accent: Color(0xFFE0A62E),
    success: Color(0xFF2E9E6B),
    danger: Color(0xFFD9534F),
  );

  static const dark = AppColors(
    bg: Color(0xFF15131E),
    surface: Color(0xFF211E2D),
    surfaceAlt: Color(0xFF2A2638),
    ink: Color(0xFFF2F0FA),
    sub: Color(0xFFA79FC4),
    border: Color(0x14FFFFFF),
    primary: Color(0xFF5B4FE0),
    primarySoft: Color(0x388A7FF0),
    accent: Color(0xFFE0A62E),
    success: Color(0xFF2E9E6B),
    danger: Color(0xFFD9534F),
  );

  @override
  AppColors copyWith({
    Color? bg,
    Color? surface,
    Color? surfaceAlt,
    Color? ink,
    Color? sub,
    Color? border,
    Color? primary,
    Color? primarySoft,
    Color? accent,
    Color? success,
    Color? danger,
  }) {
    return AppColors(
      bg: bg ?? this.bg,
      surface: surface ?? this.surface,
      surfaceAlt: surfaceAlt ?? this.surfaceAlt,
      ink: ink ?? this.ink,
      sub: sub ?? this.sub,
      border: border ?? this.border,
      primary: primary ?? this.primary,
      primarySoft: primarySoft ?? this.primarySoft,
      accent: accent ?? this.accent,
      success: success ?? this.success,
      danger: danger ?? this.danger,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      bg: Color.lerp(bg, other.bg, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceAlt: Color.lerp(surfaceAlt, other.surfaceAlt, t)!,
      ink: Color.lerp(ink, other.ink, t)!,
      sub: Color.lerp(sub, other.sub, t)!,
      border: Color.lerp(border, other.border, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      primarySoft: Color.lerp(primarySoft, other.primarySoft, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      success: Color.lerp(success, other.success, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
    );
  }
}

extension AppColorsX on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}
