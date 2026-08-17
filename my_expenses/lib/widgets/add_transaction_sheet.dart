import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../models/category.dart';
import '../models/transaction.dart';
import '../state/app_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../util/format.dart';
import 'common.dart';

Future<void> showAddTransactionSheet(BuildContext context) {
  final state = context.read<AppState>();
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const AddTransactionSheet(),
  ).whenComplete(() {
    if (state.showAdd) state.closeAdd();
  });
}

class AddTransactionSheet extends StatelessWidget {
  const AddTransactionSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final state = context.watch<AppState>();
    final form = state.form;
    final isEditing = state.editingId != null;

    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.88,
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
                    isEditing ? 'Edit transaction' : 'Add transaction',
                    style: headFont(size: 16, color: c.ink),
                  ),
                  isEditing
                      ? IconCircleButton(
                          icon: Icons.delete_outline,
                          color: c.danger,
                          onPressed: () {
                            state.deleteEditing();
                            Navigator.of(context).pop();
                          },
                        )
                      : const SizedBox(width: 40),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _TypeButton(
                            label: 'Expense',
                            selected: form.type == TxType.expense,
                            selectedColor: c.danger,
                            onTap: () => state.setFormType(TxType.expense),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _TypeButton(
                            label: 'Income',
                            selected: form.type == TxType.income,
                            selectedColor: c.success,
                            onTap: () => state.setFormType(TxType.income),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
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
                            controller: TextEditingController(text: form.amount)
                              ..selection = TextSelection.collapsed(
                                offset: form.amount.length,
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
                            onChanged: state.setFormAmount,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    LabeledField(
                      label: 'Description',
                      child: TextField(
                        controller:
                            TextEditingController(text: form.description)
                              ..selection = TextSelection.collapsed(
                                offset: form.description.length,
                              ),
                        decoration: const InputDecoration(
                          hintText: 'What was it for?',
                        ),
                        onChanged: state.setFormDescription,
                      ),
                    ),
                    FieldLabel('Category'),
                    GridView.count(
                      crossAxisCount: 4,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 0.85,
                      children: kCategories.map((cat) {
                        final active = form.category == cat.key;
                        return GestureDetector(
                          onTap: () => state.setFormCategory(cat.key),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: active ? cat.color : Colors.transparent,
                                width: 1.5,
                              ),
                              color: active
                                  ? cat.color.withValues(alpha: 0.07)
                                  : Colors.transparent,
                            ),
                            padding: const EdgeInsets.symmetric(
                              vertical: 8,
                              horizontal: 4,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 34,
                                  height: 34,
                                  decoration: BoxDecoration(
                                    color: active
                                        ? cat.color
                                        : cat.color.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  alignment: Alignment.center,
                                  child: Icon(
                                    cat.icon,
                                    size: 17,
                                    color: active ? Colors.white : cat.color,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  cat.label,
                                  textAlign: TextAlign.center,
                                  style: bodyFont(size: 10.5, color: c.ink),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 18),
                    LabeledField(
                      label: 'Date',
                      child: GestureDetector(
                        onTap: () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: form.date,
                            firstDate: DateTime(2020),
                            lastDate: DateTime(2035),
                          );
                          if (picked != null) state.setFormDate(picked);
                        },
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 13,
                          ),
                          decoration: BoxDecoration(
                            color: c.surfaceAlt,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: c.border),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  _fmtDate(form.date),
                                  style: bodyFont(size: 15, color: c.ink),
                                ),
                              ),
                              Icon(
                                Icons.calendar_today_outlined,
                                size: 16,
                                color: c.sub,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    _ToggleRow(
                      icon: Icons.autorenew,
                      label: 'Repeats monthly',
                      value: form.repeat,
                      onChanged: (_) => state.toggleFormRepeat(),
                    ),
                    _ToggleRow(
                      icon: Icons.group_outlined,
                      label: 'Split with others',
                      value: form.split,
                      onChanged: (_) => state.toggleFormSplit(),
                    ),
                    if (form.split)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: LabeledField(
                                label: 'People sharing',
                                child: TextField(
                                  controller:
                                      TextEditingController(
                                          text: form.participants,
                                        )
                                        ..selection = TextSelection.collapsed(
                                          offset: form.participants.length,
                                        ),
                                  keyboardType: TextInputType.number,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly,
                                  ],
                                  onChanged: state.setFormParticipants,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 18),
                              child: Text(
                                '${formatAmount(state.splitPerPerson)} each',
                                style: bodyFont(size: 13, color: c.sub),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: PrimaryButton(
                label: isEditing ? 'Save changes' : 'Add transaction',
                onPressed: () {
                  state.saveTransaction();
                  if (!state.showAdd) Navigator.of(context).pop();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String _fmtDate(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

class _TypeButton extends StatelessWidget {
  final String label;
  final bool selected;
  final Color selectedColor;
  final VoidCallback onTap;

  const _TypeButton({
    required this.label,
    required this.selected,
    required this.selectedColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? selectedColor : c.surfaceAlt,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          label,
          style: headFont(size: 14, color: selected ? Colors.white : c.sub),
        ),
      ),
    );
  }
}

class _ToggleRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _ToggleRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(icon, size: 17, color: c.sub),
          const SizedBox(width: 12),
          Expanded(
            child: Text(label, style: bodyFont(size: 14.5, color: c.ink)),
          ),
          AppSwitch(value: value, onChanged: onChanged),
        ],
      ),
    );
  }
}
