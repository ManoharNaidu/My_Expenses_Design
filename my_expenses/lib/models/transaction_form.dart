import 'transaction.dart';

class TransactionFormData {
  final String amount;
  final String description;
  final String category;
  final DateTime date;
  final TxType type;
  final bool repeat;
  final bool split;
  final String participants;

  const TransactionFormData({
    this.amount = '',
    this.description = '',
    this.category = 'groceries',
    required this.date,
    this.type = TxType.expense,
    this.repeat = false,
    this.split = false,
    this.participants = '2',
  });

  TransactionFormData copyWith({
    String? amount,
    String? description,
    String? category,
    DateTime? date,
    TxType? type,
    bool? repeat,
    bool? split,
    String? participants,
  }) {
    return TransactionFormData(
      amount: amount ?? this.amount,
      description: description ?? this.description,
      category: category ?? this.category,
      date: date ?? this.date,
      type: type ?? this.type,
      repeat: repeat ?? this.repeat,
      split: split ?? this.split,
      participants: participants ?? this.participants,
    );
  }
}
