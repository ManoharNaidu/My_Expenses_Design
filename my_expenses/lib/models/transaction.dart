enum TxType { expense, income }

class Transaction {
  final String id;
  final DateTime date;
  final String description;
  final String category;
  final TxType type;
  final double amount;
  final bool split;
  final int? participants;

  const Transaction({
    required this.id,
    required this.date,
    required this.description,
    required this.category,
    required this.type,
    required this.amount,
    this.split = false,
    this.participants,
  });

  Transaction copyWith({
    String? description,
    String? category,
    DateTime? date,
    TxType? type,
    double? amount,
    bool? split,
    int? participants,
  }) {
    return Transaction(
      id: id,
      date: date ?? this.date,
      description: description ?? this.description,
      category: category ?? this.category,
      type: type ?? this.type,
      amount: amount ?? this.amount,
      split: split ?? this.split,
      participants: split == false ? null : (participants ?? this.participants),
    );
  }
}
