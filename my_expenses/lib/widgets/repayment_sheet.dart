import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/app_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'common.dart';

Future<void> showRepaymentSheet(BuildContext context) {
  final state = context.read<AppState>();
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const RepaymentSheet(),
  ).whenComplete(() {
    if (state.repayFor != null) state.closeRepay();
  });
}

class RepaymentSheet extends StatelessWidget {
  const RepaymentSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final state = context.watch<AppState>();

    return Container(
      decoration: BoxDecoration(
        color: c.bg,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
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
                    'Add repayment',
                    style: headFont(size: 16, color: c.ink),
                  ),
                  const SizedBox(width: 40),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
              child: Column(
                children: [
                  Text(
                    state.repayForLabel,
                    style: bodyFont(size: 12.5, color: c.sub),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text('₹', style: headFont(size: 26, color: c.sub)),
                      const SizedBox(width: 6),
                      SizedBox(
                        width: 200,
                        child: TextField(
                          controller:
                              TextEditingController(text: state.repayAmount)
                                ..selection = TextSelection.collapsed(
                                  offset: state.repayAmount.length,
                                ),
                          textAlign: TextAlign.center,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          style: headFont(
                            weight: FontWeight.w800,
                            size: 40,
                            color: c.ink,
                          ),
                          decoration: InputDecoration(
                            hintText: '0',
                            hintStyle: headFont(
                              weight: FontWeight.w800,
                              size: 40,
                              color: c.sub,
                            ),
                            border: InputBorder.none,
                            filled: false,
                            contentPadding: EdgeInsets.zero,
                          ),
                          onChanged: state.setRepayAmount,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: PrimaryButton(
                label: 'Confirm repayment',
                onPressed: () {
                  state.submitRepay();
                  if (state.repayFor == null) Navigator.of(context).pop();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
