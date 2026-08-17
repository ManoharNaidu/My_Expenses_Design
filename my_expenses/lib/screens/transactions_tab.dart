import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/app_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/add_transaction_sheet.dart';
import '../widgets/common.dart';
import 'home_tab.dart';

class TransactionsTab extends StatelessWidget {
  const TransactionsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final state = context.watch<AppState>();
    final groups = state.groupedTx;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
      children: [
        const PageHeader('Transactions'),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
          decoration: BoxDecoration(
            color: c.surfaceAlt,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(Icons.search, size: 16, color: c.sub),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search transactions',
                    hintStyle: bodyFont(size: 14, color: c.sub),
                    border: InputBorder.none,
                    filled: false,
                    contentPadding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                  style: bodyFont(size: 14, color: c.ink),
                  onChanged: state.setSearch,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            _FilterChip(
              label: 'All',
              selected: state.txFilter == 'all',
              onTap: () => state.setTxFilter('all'),
            ),
            const SizedBox(width: 8),
            _FilterChip(
              label: 'Expenses',
              selected: state.txFilter == 'expense',
              onTap: () => state.setTxFilter('expense'),
            ),
            const SizedBox(width: 8),
            _FilterChip(
              label: 'Income',
              selected: state.txFilter == 'income',
              onTap: () => state.setTxFilter('income'),
            ),
          ],
        ),
        const SizedBox(height: 6),
        if (groups.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 40),
            child: Center(
              child: Text(
                'No transactions match your search.',
                style: bodyFont(size: 14, color: c.sub),
              ),
            ),
          )
        else
          for (final g in groups) ...[
            Padding(
              padding: const EdgeInsets.only(top: 16, bottom: 6),
              child: Text(
                g.label.toUpperCase(),
                style: bodyFont(
                  weight: FontWeight.w700,
                  size: 12,
                  color: c.sub,
                ).copyWith(letterSpacing: 0.5),
              ),
            ),
            for (final t in g.items)
              TxRow(
                tx: t,
                showSplit: true,
                onTap: () {
                  state.openEdit(t.id);
                  showAddTransactionSheet(context);
                },
              ),
          ],
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? c.primary : c.surfaceAlt,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: bodyFont(
            weight: FontWeight.w600,
            size: 13,
            color: selected ? Colors.white : c.sub,
          ),
        ),
      ),
    );
  }
}
