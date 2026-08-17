class StagedRow {
  final String description;
  final DateTime date;
  final double amount;
  final String category;
  final bool selected;

  const StagedRow({
    required this.description,
    required this.date,
    required this.amount,
    required this.category,
    this.selected = true,
  });

  StagedRow copyWith({bool? selected}) => StagedRow(
    description: description,
    date: date,
    amount: amount,
    category: category,
    selected: selected ?? this.selected,
  );
}
