import 'package:intl/intl.dart';

final _amountFormat = NumberFormat('#,##,##0', 'en_IN');

String formatAmount(num n) => '₹${_amountFormat.format(n.abs().round())}';

String formatDateShort(DateTime d) => DateFormat('d MMM', 'en_IN').format(d);

String formatDateGroup(DateTime d) =>
    DateFormat('EEEE, d MMM', 'en_IN').format(d);

DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);
