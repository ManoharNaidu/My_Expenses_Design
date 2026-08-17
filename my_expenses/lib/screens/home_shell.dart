import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/app_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/add_transaction_sheet.dart';
import 'budgets_tab.dart';
import 'debts_tab.dart';
import 'home_tab.dart';
import 'settings_tab.dart';
import 'transactions_tab.dart';

class HomeShell extends StatelessWidget {
  const HomeShell({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final state = context.watch<AppState>();

    final Widget body = switch (state.tab) {
      AppTab.home => const HomeTab(),
      AppTab.transactions => const TransactionsTab(),
      AppTab.budgets => const BudgetsTab(),
      AppTab.debts => const DebtsTab(),
      AppTab.settings => const SettingsTab(),
    };

    return Scaffold(
      backgroundColor: c.bg,
      body: Stack(
        children: [
          body,
          if (state.toast != null)
            Positioned(
              left: 20,
              right: 20,
              bottom: 96,
              child: _Toast(message: state.toast!),
            ),
        ],
      ),
      floatingActionButton: _FabButton(
        onTap: () {
          state.openAddNew();
          showAddTransactionSheet(context);
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: _TabBar(current: state.tab, onTab: state.setTab),
    );
  }
}

class _Toast extends StatelessWidget {
  final String message;
  const _Toast({required this.message});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Material(
      color: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: c.ink,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: bodyFont(size: 13.5, color: c.bg),
        ),
      ),
    );
  }
}

class _TabBar extends StatelessWidget {
  final AppTab current;
  final ValueChanged<AppTab> onTab;

  const _TabBar({required this.current, required this.onTab});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return BottomAppBar(
      color: c.surface,
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      padding: const EdgeInsets.fromLTRB(8, 10, 8, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _TabButton(
            icon: Icons.home_outlined,
            label: 'Home',
            active: current == AppTab.home,
            onTap: () => onTab(AppTab.home),
          ),
          _TabButton(
            icon: Icons.receipt_long_outlined,
            label: 'Activity',
            active: current == AppTab.transactions,
            onTap: () => onTab(AppTab.transactions),
          ),
          const SizedBox(width: 48),
          _TabButton(
            icon: Icons.savings_outlined,
            label: 'Budgets',
            active: current == AppTab.budgets,
            onTap: () => onTab(AppTab.budgets),
          ),
          _TabButton(
            icon: Icons.tune,
            label: 'More',
            active: current == AppTab.settings,
            onTap: () => onTab(AppTab.settings),
          ),
        ],
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _TabButton({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final color = active ? c.primary : c.sub;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 20, color: color),
            const SizedBox(height: 3),
            Text(
              label,
              style: bodyFont(
                weight: FontWeight.w600,
                size: 10.5,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FabButton extends StatelessWidget {
  final VoidCallback onTap;
  const _FabButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return FloatingActionButton(
      onPressed: onTap,
      backgroundColor: c.primary,
      elevation: 6,
      shape: const CircleBorder(),
      child: const Icon(Icons.add, color: Colors.white, size: 24),
    );
  }
}
