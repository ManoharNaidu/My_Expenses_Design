import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../state/app_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../util/format.dart';
import '../widgets/category_badge.dart';
import '../widgets/common.dart';
import '../widgets/progress_track.dart';

class BudgetsTab extends StatelessWidget {
  const BudgetsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final state = context.watch<AppState>();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
      children: [
        const PageHeader('Budgets'),
        Container(
          padding: const EdgeInsets.all(18),
          margin: const EdgeInsets.only(bottom: 18),
          decoration: BoxDecoration(
            color: c.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: c.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Total budget this month',
                style: bodyFont(size: 13, color: c.sub),
              ),
              const SizedBox(height: 6),
              Text(
                formatAmount(state.totalBudgetLimit),
                style: headFont(
                  weight: FontWeight.w800,
                  size: 32,
                  color: c.ink,
                ),
              ),
              const SizedBox(height: 10),
              ProgressTrack(pct: state.totalBudgetPct, fillColor: c.primary),
              const SizedBox(height: 8),
              Text(
                '${formatAmount(state.totalBudgetSpent)} spent so far this month',
                style: bodyFont(size: 12.5, color: c.sub),
              ),
            ],
          ),
        ),
        for (final b in state.budgetRows)
          Container(
            padding: const EdgeInsets.all(14),
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
              color: c.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: c.border),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    CategoryBadge(categoryKey: b.category.key, size: 34),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            b.category.label,
                            style: bodyFont(
                              weight: FontWeight.w600,
                              size: 14.5,
                              color: c.ink,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${formatAmount(b.spent)} of ${formatAmount(b.limit)}${b.over ? ' · over budget' : ''}',
                            style: bodyFont(
                              size: 12,
                              color: b.over ? c.danger : c.sub,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 76,
                      child: TextFormField(
                        key: ValueKey('${b.category.key}-${b.limit}'),
                        initialValue: b.limit.round().toString(),
                        textAlign: TextAlign.right,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        style: bodyFont(size: 13, color: c.ink),
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 6,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(color: c.border),
                          ),
                        ),
                        onFieldSubmitted: (v) => state.setBudgetLimit(
                          b.category.key,
                          double.tryParse(v) ?? 0,
                        ),
                        onTapOutside: (_) => FocusScope.of(context).unfocus(),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ProgressTrack(
                  pct: b.pct,
                  fillColor: b.over ? c.danger : b.category.color,
                ),
              ],
            ),
          ),
      ],
    );
  }
}
