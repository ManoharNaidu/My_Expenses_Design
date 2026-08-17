import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/category.dart';
import '../state/app_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import '../widgets/import_sheet.dart';

class SettingsTab extends StatelessWidget {
  const SettingsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final state = context.watch<AppState>();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
      children: [
        const PageHeader('Settings'),
        Container(
          padding: const EdgeInsets.all(16),
          margin: const EdgeInsets.only(bottom: 22),
          decoration: BoxDecoration(
            color: c.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: c.border),
          ),
          child: Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: c.primary,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  state.userName.substring(0, 1),
                  style: headFont(size: 17, color: Colors.white),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    state.userName,
                    style: bodyFont(
                      weight: FontWeight.w600,
                      size: 14.5,
                      color: c.ink,
                    ),
                  ),
                  Text(
                    state.userEmail,
                    style: bodyFont(size: 12.5, color: c.sub),
                  ),
                ],
              ),
            ],
          ),
        ),
        _GroupLabel('Preferences'),
        _SettingsCard(
          children: [
            _SettingsRow(
              icon: state.dark
                  ? Icons.wb_sunny_outlined
                  : Icons.dark_mode_outlined,
              label: 'Dark mode',
              trailing: AppSwitch(
                value: state.dark,
                onChanged: (_) => state.toggleDark(),
              ),
              showBorder: true,
            ),
            _SettingsRow(
              icon: Icons.payments_outlined,
              label: 'Currency',
              trailing: Wrap(
                spacing: 4,
                children: kCurrencies.map((cu) {
                  final active = state.currency == cu;
                  return GestureDetector(
                    onTap: () => state.setCurrency(cu),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: active ? c.primary : c.surfaceAlt,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        cu,
                        style: bodyFont(
                          weight: FontWeight.w700,
                          size: 12,
                          color: active ? Colors.white : c.sub,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              showBorder: false,
            ),
          ],
        ),
        _GroupLabel('Security'),
        _SettingsCard(
          children: [
            _SettingsRow(
              icon: Icons.lock_outline,
              label: 'App lock',
              trailing: AppSwitch(
                value: state.appLockOn,
                onChanged: (_) => state.toggleLock(),
              ),
              showBorder: state.appLockOn,
            ),
            if (state.appLockOn)
              _SettingsRow(
                icon: Icons.fingerprint,
                label: 'Use biometric unlock',
                trailing: AppSwitch(
                  value: state.bioOn,
                  onChanged: (_) => state.toggleBio(),
                ),
                showBorder: false,
              ),
          ],
        ),
        _GroupLabel('Categories'),
        Container(
          padding: const EdgeInsets.all(16),
          margin: const EdgeInsets.only(bottom: 20),
          decoration: BoxDecoration(
            color: c.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: c.border),
          ),
          child: Wrap(
            spacing: 10,
            runSpacing: 10,
            children: state.userCategories.map((key) {
              final cat = categoryFor(key);
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: cat.color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      cat.label,
                      style: bodyFont(
                        weight: FontWeight.w600,
                        size: 13,
                        color: cat.color,
                      ),
                    ),
                    const SizedBox(width: 6),
                    GestureDetector(
                      onTap: () => state.removeUserCategory(key),
                      child: Text(
                        '×',
                        style: bodyFont(
                          weight: FontWeight.w700,
                          size: 15,
                          color: cat.color,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
        _GroupLabel('Reports'),
        _SettingsCard(
          footer: state.digestOn
              ? Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                  child: Text(
                    'Every Monday at 6:00 PM, sent to ${state.userEmail}',
                    style: bodyFont(size: 12.5, color: c.sub),
                  ),
                )
              : null,
          children: [
            _SettingsRow(
              icon: Icons.mail_outline,
              label: 'Weekly digest email',
              trailing: AppSwitch(
                value: state.digestOn,
                onChanged: (_) => state.toggleDigest(),
              ),
              showBorder: false,
            ),
          ],
        ),
        _GroupLabel('Data'),
        _SettingsCard(
          children: [
            _SettingsRow(
              icon: Icons.upload_outlined,
              label: 'Import bank statement (PDF)',
              trailing: Icon(Icons.chevron_right, size: 16, color: c.sub),
              showBorder: false,
              onTap: () {
                state.openImport();
                showImportSheet(context);
              },
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: state.logout,
              style: OutlinedButton.styleFrom(
                foregroundColor: c.danger,
                side: BorderSide(color: c.border),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              icon: Icon(Icons.logout, size: 17, color: c.danger),
              label: Text(
                'Log out',
                style: headFont(size: 15, color: c.danger),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _GroupLabel extends StatelessWidget {
  final String text;
  const _GroupLabel(this.text);

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text.toUpperCase(),
        style: bodyFont(
          weight: FontWeight.w700,
          size: 12,
          color: c.sub,
        ).copyWith(letterSpacing: 0.5),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  final List<Widget> children;
  final Widget? footer;
  const _SettingsCard({required this.children, this.footer});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: c.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(children: [...children, ?footer]),
    );
  }
}

class _SettingsRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final Widget trailing;
  final bool showBorder;
  final VoidCallback? onTap;

  const _SettingsRow({
    required this.icon,
    required this.label,
    required this.trailing,
    required this.showBorder,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          border: showBorder
              ? Border(bottom: BorderSide(color: c.border))
              : null,
        ),
        child: Row(
          children: [
            Icon(icon, size: 17, color: c.sub),
            const SizedBox(width: 12),
            Expanded(
              child: Text(label, style: bodyFont(size: 14.5, color: c.ink)),
            ),
            trailing,
          ],
        ),
      ),
    );
  }
}
