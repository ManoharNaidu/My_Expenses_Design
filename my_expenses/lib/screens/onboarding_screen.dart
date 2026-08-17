import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/category.dart';
import '../state/app_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final state = context.watch<AppState>();
    final onStep1 = state.onbStep == OnbStep.persona;

    return Scaffold(
      backgroundColor: c.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(26, 24, 26, 26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _Dot(active: true, color: c.primary),
                  const SizedBox(width: 6),
                  _Dot(active: onStep1, color: onStep1 ? c.primary : c.border),
                ],
              ),
              const SizedBox(height: 28),
              if (!onStep1)
                ..._categoriesStep(context, c, state)
              else
                ..._personaStep(context, c, state),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _categoriesStep(
    BuildContext context,
    AppColors c,
    AppState state,
  ) {
    return [
      Text('What do you spend on?', style: headFont(size: 26, color: c.ink)),
      const SizedBox(height: 6),
      Text(
        'Pick a few to personalise your categories.',
        style: bodyFont(size: 15, color: c.sub),
      ),
      const SizedBox(height: 28),
      Wrap(
        spacing: 10,
        runSpacing: 10,
        children: kCategories.map((cat) {
          final active = state.onbSelected[cat.key] ?? false;
          return GestureDetector(
            onTap: () => state.toggleOnbCategory(cat.key),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
              decoration: BoxDecoration(
                color: active ? cat.color : c.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: active ? cat.color : c.border,
                  width: 1.5,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    cat.icon,
                    size: 14,
                    color: active ? Colors.white : cat.color,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    cat.label,
                    style: bodyFont(
                      weight: FontWeight.w600,
                      size: 13,
                      color: active ? Colors.white : c.ink,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
      const SizedBox(height: 28),
      PrimaryButton(label: 'Next', onPressed: state.goOnbStep1),
    ];
  }

  List<Widget> _personaStep(BuildContext context, AppColors c, AppState state) {
    return [
      Text('How do you track money?', style: headFont(size: 26, color: c.ink)),
      const SizedBox(height: 6),
      Text(
        'This tunes tips and defaults for you.',
        style: bodyFont(size: 15, color: c.sub),
      ),
      const SizedBox(height: 24),
      Column(
        children: kPersonas.map((p) {
          final active = state.persona == p.key;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: GestureDetector(
              onTap: () => state.setPersona(p.key),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: active ? c.primarySoft : c.surface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: active ? c.primary : c.border,
                    width: 1.5,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(p.title, style: headFont(size: 15, color: c.ink)),
                    const SizedBox(height: 4),
                    Text(p.desc, style: bodyFont(size: 13, color: c.sub)),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
      const SizedBox(height: 12),
      PrimaryButton(label: 'Get started', onPressed: state.finishOnboarding),
    ];
  }
}

class _Dot extends StatelessWidget {
  final bool active;
  final Color color;
  const _Dot({required this.active, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 4,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}
