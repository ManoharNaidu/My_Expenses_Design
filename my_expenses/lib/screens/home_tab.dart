import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/category.dart';
import '../models/transaction.dart';
import '../state/app_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../util/format.dart';
import '../widgets/add_transaction_sheet.dart';
import '../widgets/category_badge.dart';
import '../widgets/common.dart';
import '../widgets/spend_donut.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final state = context.watch<AppState>();
    final hour = DateTime.now().hour;
    final greeting = hour < 12 ? 'Good morning' : 'Good afternoon';
    final catSpend = state.categorySpendFull.take(5).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(greeting, style: bodyFont(size: 13, color: c.sub)),
                Text(state.userName, style: headFont(size: 21, color: c.ink)),
              ],
            ),
            Row(
              children: [
                IconCircleButton(
                  icon: state.dark
                      ? Icons.wb_sunny_outlined
                      : Icons.dark_mode_outlined,
                  onPressed: state.toggleDark,
                ),
                const SizedBox(width: 8),
                IconCircleButton(
                  icon: Icons.notifications_outlined,
                  onPressed: () {},
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: c.primary,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Total balance',
                style: bodyFont(
                  size: 13,
                  color: Colors.white.withValues(alpha: 0.85),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                formatAmount(state.balance),
                style: headFont(
                  weight: FontWeight.w800,
                  size: 32,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  _BalanceStat(
                    icon: Icons.arrow_outward,
                    iconColor: const Color(0xFFB9F0D2),
                    label: 'Income',
                    value: formatAmount(state.income),
                  ),
                  const SizedBox(width: 22),
                  _BalanceStat(
                    icon: Icons.south_east,
                    iconColor: const Color(0xFFF5C9C7),
                    label: 'Spent',
                    value: formatAmount(state.expense),
                  ),
                ],
              ),
            ],
          ),
        ),
        if (state.hasOverBudget)
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: GestureDetector(
              onTap: () => state.setTab(AppTab.budgets),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: c.danger.withValues(alpha: 0.09),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      state.overBudgetText,
                      style: bodyFont(
                        weight: FontWeight.w600,
                        size: 13,
                        color: c.danger,
                      ),
                    ),
                    Icon(Icons.chevron_right, size: 16, color: c.danger),
                  ],
                ),
              ),
            ),
          ),
        SectionTitleRow(title: 'Spending this month'),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: c.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: c.border),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SpendDonut(
                segments: state.categorySpendFull
                    .map((e) => MapEntry(categoryFor(e.key).color, e.value))
                    .toList(),
                centerLabel: 'Spent',
                centerValue: formatAmount(state.expense),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: catSpend.map((e) {
                    final cat = categoryFor(e.key);
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          Container(
                            width: 9,
                            height: 9,
                            decoration: BoxDecoration(
                              color: cat.color,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              cat.label,
                              style: bodyFont(size: 13, color: c.ink),
                            ),
                          ),
                          Text(
                            formatAmount(e.value),
                            style: bodyFont(
                              weight: FontWeight.w600,
                              size: 13,
                              color: c.sub,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
        SectionTitleRow(
          title: 'Recent transactions',
          actionLabel: 'See all',
          onAction: () => state.setTab(AppTab.transactions),
        ),
        Column(
          children: state.recentTx
              .map(
                (t) => TxRow(
                  tx: t,
                  onTap: () {
                    state.openEdit(t.id);
                    showAddTransactionSheet(context);
                  },
                ),
              )
              .toList(),
        ),
        SectionTitleRow(
          title: 'Debts',
          actionLabel: 'See all',
          onAction: () => state.setTab(AppTab.debts),
        ),
        GestureDetector(
          onTap: () => state.setTab(AppTab.debts),
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: c.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: c.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('You owe', style: bodyFont(size: 13, color: c.sub)),
                const SizedBox(height: 4),
                Text(
                  formatAmount(state.totalDebt),
                  style: headFont(
                    weight: FontWeight.w800,
                    size: 22,
                    color: c.ink,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${state.debts.length} active debts',
                  style: bodyFont(size: 12.5, color: c.sub),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _BalanceStat extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;

  const _BalanceStat({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 26,
          height: 26,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.18),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Icon(icon, size: 14, color: iconColor),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: bodyFont(
                size: 11,
                color: Colors.white.withValues(alpha: 0.8),
              ),
            ),
            Text(value, style: headFont(size: 14, color: Colors.white)),
          ],
        ),
      ],
    );
  }
}

class TxRow extends StatelessWidget {
  final Transaction tx;
  final VoidCallback onTap;
  final bool showSplit;

  const TxRow({
    super.key,
    required this.tx,
    required this.onTap,
    this.showSplit = false,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isIncome = tx.type == TxType.income;
    final metaParts = [
      categoryFor(tx.category).label,
      formatDateShort(tx.date),
    ];
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          child: Row(
            children: [
              CategoryBadge(categoryKey: tx.category, size: 40),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tx.description,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: bodyFont(
                        weight: FontWeight.w600,
                        size: 14.5,
                        color: c.ink,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      showSplit && tx.split
                          ? '${metaParts.join(' · ')} · Split ${tx.participants} ways'
                          : metaParts.join(' · '),
                      style: bodyFont(size: 12.5, color: c.sub),
                    ),
                  ],
                ),
              ),
              Text(
                '${isIncome ? '+' : '−'}${formatAmount(tx.amount)}',
                style: headFont(size: 14, color: isIncome ? c.success : c.ink),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
