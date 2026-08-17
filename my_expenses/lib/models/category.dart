import 'package:flutter/material.dart';

/// A spending/income category. Colors and keys mirror the original design
/// tokens exactly so budgets, legends, and badges stay visually consistent.
class ExpenseCategory {
  final String key;
  final String label;
  final Color color;
  final IconData icon;

  const ExpenseCategory({
    required this.key,
    required this.label,
    required this.color,
    required this.icon,
  });
}

const List<ExpenseCategory> kCategories = [
  ExpenseCategory(
    key: 'groceries',
    label: 'Groceries',
    color: Color(0xFF3E9B6D),
    icon: Icons.shopping_cart_outlined,
  ),
  ExpenseCategory(
    key: 'rent',
    label: 'Rent',
    color: Color(0xFF5B4FE0),
    icon: Icons.home_outlined,
  ),
  ExpenseCategory(
    key: 'salary',
    label: 'Salary',
    color: Color(0xFF2FAE66),
    icon: Icons.payments_outlined,
  ),
  ExpenseCategory(
    key: 'subscriptions',
    label: 'Subscriptions',
    color: Color(0xFFC24E93),
    icon: Icons.autorenew,
  ),
  ExpenseCategory(
    key: 'transport',
    label: 'Transport',
    color: Color(0xFF3B8FC4),
    icon: Icons.directions_car_outlined,
  ),
  ExpenseCategory(
    key: 'dining',
    label: 'Dining',
    color: Color(0xFFE0A62E),
    icon: Icons.restaurant_outlined,
  ),
  ExpenseCategory(
    key: 'shopping',
    label: 'Shopping',
    color: Color(0xFFD9534F),
    icon: Icons.shopping_bag_outlined,
  ),
  ExpenseCategory(
    key: 'utilities',
    label: 'Utilities',
    color: Color(0xFFC79A1E),
    icon: Icons.bolt_outlined,
  ),
  ExpenseCategory(
    key: 'entertainment',
    label: 'Entertainment',
    color: Color(0xFF8B5FBF),
    icon: Icons.movie_outlined,
  ),
  ExpenseCategory(
    key: 'health',
    label: 'Health',
    color: Color(0xFFE0554F),
    icon: Icons.favorite_outline,
  ),
  ExpenseCategory(
    key: 'travel',
    label: 'Travel',
    color: Color(0xFF2FA9A0),
    icon: Icons.flight_outlined,
  ),
  ExpenseCategory(
    key: 'other',
    label: 'Other',
    color: Color(0xFF8A8798),
    icon: Icons.more_horiz,
  ),
];

final Map<String, ExpenseCategory> kCategoriesByKey = {
  for (final c in kCategories) c.key: c,
};

ExpenseCategory categoryFor(String key) =>
    kCategoriesByKey[key] ?? kCategoriesByKey['other']!;
