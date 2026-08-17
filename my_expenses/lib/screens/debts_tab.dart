import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/app_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../util/format.dart';
import '../widgets/common.dart';
import '../widgets/progress_track.dart';
import '../widgets/repayment_sheet.dart';

class DebtsTab extends StatelessWidget {
  const DebtsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final state = context.watch<AppState>();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
      children: [
        const PageHeader('Debts'),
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
              Text('Total you owe', style: bodyFont(size: 13, color: c.sub)),
              const SizedBox(height: 6),
              Text(
                formatAmount(state.totalDebt),
                style: headFont(
                  weight: FontWeight.w800,
                  size: 32,
                  color: c.ink,
                ),
              ),
            ],
          ),
        ),
        for (final d in state.debts)
          Container(
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: c.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: c.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          d.creditor,
                          style: bodyFont(
                            weight: FontWeight.w600,
                            size: 14.5,
                            color: c.ink,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${d.category} · due ${formatDateShort(d.due)}',
                          style: bodyFont(size: 12.5, color: c.sub),
                        ),
                      ],
                    ),
                    Text(
                      formatAmount(d.balance),
                      style: headFont(size: 15, color: c.ink),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ProgressTrack(pct: state.debtPct(d), fillColor: c.primary),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${state.debtPct(d).round()}% paid off',
                      style: bodyFont(size: 12, color: c.sub),
                    ),
                    GestureDetector(
                      onTap: () {
                        state.openRepay(d.id);
                        showRepaymentSheet(context);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: c.primarySoft,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          'Add repayment',
                          style: bodyFont(
                            weight: FontWeight.w700,
                            size: 12.5,
                            color: c.primary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
      ],
    );
  }
}
