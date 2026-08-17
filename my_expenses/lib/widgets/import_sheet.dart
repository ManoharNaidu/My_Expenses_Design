import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/category.dart';
import '../state/app_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../util/format.dart';
import 'common.dart';

Future<void> showImportSheet(BuildContext context) {
  final state = context.read<AppState>();
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const ImportSheet(),
  ).whenComplete(() {
    if (state.showImport) state.closeImport();
  });
}

class ImportSheet extends StatelessWidget {
  const ImportSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final state = context.watch<AppState>();

    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.82,
      child: Container(
        decoration: BoxDecoration(
          color: c.bg,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconCircleButton(
                    icon: Icons.close,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  Text(
                    'Import statement',
                    style: headFont(size: 16, color: c.ink),
                  ),
                  const SizedBox(width: 40),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                child: _buildStep(context, c, state),
              ),
            ),
            if (state.importStep == ImportStep.review)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                child: PrimaryButton(
                  label: state.confirmImportLabel,
                  onPressed: state.confirmImport,
                ),
              ),
            if (state.importStep == ImportStep.done)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                child: PrimaryButton(
                  label: 'Done',
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStep(BuildContext context, AppColors c, AppState state) {
    switch (state.importStep) {
      case ImportStep.idle:
        return GestureDetector(
          onTap: state.startUpload,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: c.border, width: 1.5),
            ),
            child: Column(
              children: [
                Icon(Icons.upload_outlined, size: 28, color: c.primary),
                const SizedBox(height: 10),
                Text(
                  'Choose a bank statement PDF',
                  style: headFont(size: 15, color: c.ink),
                ),
                const SizedBox(height: 4),
                Text(
                  "We'll read it and suggest categories automatically.",
                  textAlign: TextAlign.center,
                  style: bodyFont(size: 13, color: c.sub),
                ),
              ],
            ),
          ),
        );
      case ImportStep.uploading:
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
          child: Column(
            children: [
              SizedBox(
                width: 34,
                height: 34,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  color: c.primary,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Reading statement.pdf…',
                style: headFont(size: 15, color: c.ink),
              ),
              const SizedBox(height: 4),
              Text(
                'Matching transactions to categories',
                style: bodyFont(size: 13, color: c.sub),
              ),
            ],
          ),
        );
      case ImportStep.review:
        final rows = state.stagedRows ?? [];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${rows.length} transactions found — review before adding.',
              style: bodyFont(size: 13, color: c.sub),
            ),
            const SizedBox(height: 8),
            for (var i = 0; i < rows.length; i++)
              GestureDetector(
                onTap: () => state.toggleStagedRow(i),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    children: [
                      Container(
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          color: rows[i].selected
                              ? c.primary
                              : Colors.transparent,
                          border: rows[i].selected
                              ? null
                              : Border.all(color: c.border, width: 1.5),
                        ),
                        alignment: Alignment.center,
                        child: rows[i].selected
                            ? const Icon(
                                Icons.check,
                                size: 13,
                                color: Colors.white,
                              )
                            : null,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              rows[i].description,
                              style: bodyFont(
                                weight: FontWeight.w600,
                                size: 14.5,
                                color: c.ink,
                              ),
                            ),
                            Text(
                              '${categoryFor(rows[i].category).label} · ${formatDateShort(rows[i].date)}',
                              style: bodyFont(size: 12.5, color: c.sub),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        '−${formatAmount(rows[i].amount)}',
                        style: headFont(size: 14, color: c.danger),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );
      case ImportStep.done:
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
          child: Column(
            children: [
              Icon(Icons.check_circle_outline, size: 34, color: c.success),
              const SizedBox(height: 10),
              Text('Imported!', style: headFont(size: 15, color: c.ink)),
              const SizedBox(height: 4),
              Text(
                '${state.lastImportedCount} transactions added to your transactions.',
                style: bodyFont(size: 13, color: c.sub),
              ),
            ],
          ),
        );
    }
  }
}
