class Debt {
  final String id;
  final String creditor;
  final String category;
  final double total;
  final double balance;
  final DateTime due;

  const Debt({
    required this.id,
    required this.creditor,
    required this.category,
    required this.total,
    required this.balance,
    required this.due,
  });

  Debt copyWith({double? balance}) => Debt(
    id: id,
    creditor: creditor,
    category: category,
    total: total,
    balance: balance ?? this.balance,
    due: due,
  );

  double get paidOffFraction =>
      total <= 0 ? 0 : ((total - balance) / total).clamp(0, 1);
}
