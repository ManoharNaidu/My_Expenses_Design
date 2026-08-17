import 'package:flutter/material.dart';

import '../models/category.dart';
import '../models/debt.dart';
import '../models/staged_row.dart';
import '../models/transaction.dart';
import '../models/transaction_form.dart';
import '../util/format.dart';

enum AppScreen { login, signup, onboarding, app }

enum AppTab { home, transactions, budgets, debts, settings }

enum ImportStep { idle, uploading, review, done }

enum OnbStep { categories, persona }

class Persona {
  final String key;
  final String title;
  final String desc;
  const Persona(this.key, this.title, this.desc);
}

const List<Persona> kPersonas = [
  Persona(
    'everyday',
    'Everyday budgeter',
    'Keep it simple: track spending, stay under budget.',
  ),
  Persona(
    'power',
    'Power user',
    'Recurring transactions, tags, detailed breakdowns.',
  ),
  Persona(
    'shared',
    'Shared expenses',
    'Split bills and trips with roommates or friends.',
  ),
];

const List<String> kCurrencies = ['INR', 'USD', 'EUR', 'GBP'];

/// Central app state: navigation, auth/onboarding fields, and all expense
/// data + derived (computed) view data. Ported from the `renderVals()` /
/// action-method logic in the original Claude Design prototype so the same
/// interactions and calculations carry over exactly.
class AppState extends ChangeNotifier {
  AppState() {
    _seedData();
  }

  // ---- navigation ----
  AppScreen screen = AppScreen.login;
  AppTab tab = AppTab.home;
  bool dark = false;

  // ---- auth / onboarding ----
  String authEmail = '';
  String authPassword = '';
  String authName = '';
  bool showPw = false;
  OnbStep onbStep = OnbStep.categories;
  Map<String, bool> onbSelected = {
    for (final c in kCategories)
      c.key: {
        'groceries',
        'rent',
        'salary',
        'dining',
        'transport',
        'shopping',
      }.contains(c.key),
  };
  String persona = 'everyday';

  // ---- profile / settings ----
  String userName = 'Priya Sharma';
  String userEmail = 'priya.sharma@gmail.com';
  String currency = 'INR';
  bool appLockOn = false;
  bool bioOn = false;
  bool digestOn = true;
  List<String> userCategories = kCategories.map((c) => c.key).toList();

  // ---- transactions ----
  List<Transaction> transactions = [];
  String search = '';
  String txFilter = 'all'; // all | expense | income

  // ---- budgets ----
  Map<String, double> budgets = {
    'groceries': 10000,
    'dining': 4000,
    'shopping': 3000,
    'transport': 1500,
    'utilities': 2000,
    'entertainment': 1500,
  };

  // ---- debts ----
  List<Debt> debts = [];

  // ---- add/edit transaction sheet ----
  bool showAdd = false;
  String? editingId;
  TransactionFormData form = TransactionFormData(date: DateTime(2026, 8, 16));

  // ---- repayment sheet ----
  String? repayFor;
  String repayAmount = '';

  // ---- import flow ----
  bool showImport = false;
  ImportStep importStep = ImportStep.idle;
  List<StagedRow>? stagedRows;
  int lastImportedCount = 0;

  // ---- toast ----
  String? toast;
  int _toastToken = 0;

  static const double _startingBalance = 81879;

  void _seedData() {
    transactions = [
      Transaction(
        id: 't1',
        date: DateTime(2026, 8, 15),
        description: 'August Salary',
        category: 'salary',
        type: TxType.income,
        amount: 85000,
      ),
      Transaction(
        id: 't2',
        date: DateTime(2026, 8, 14),
        description: 'Rent - August',
        category: 'rent',
        type: TxType.expense,
        amount: 18000,
      ),
      Transaction(
        id: 't3',
        date: DateTime(2026, 8, 14),
        description: 'BigBasket order',
        category: 'groceries',
        type: TxType.expense,
        amount: 2340,
      ),
      Transaction(
        id: 't4',
        date: DateTime(2026, 8, 13),
        description: 'Pizza night',
        category: 'dining',
        type: TxType.expense,
        amount: 650,
      ),
      Transaction(
        id: 't5',
        date: DateTime(2026, 8, 12),
        description: 'Uber rides',
        category: 'transport',
        type: TxType.expense,
        amount: 420,
      ),
      Transaction(
        id: 't6',
        date: DateTime(2026, 8, 11),
        description: 'Netflix',
        category: 'subscriptions',
        type: TxType.expense,
        amount: 499,
      ),
      Transaction(
        id: 't7',
        date: DateTime(2026, 8, 10),
        description: 'Myntra - shoes',
        category: 'shopping',
        type: TxType.expense,
        amount: 3200,
      ),
      Transaction(
        id: 't8',
        date: DateTime(2026, 8, 9),
        description: 'Electricity bill',
        category: 'utilities',
        type: TxType.expense,
        amount: 1800,
      ),
      Transaction(
        id: 't9',
        date: DateTime(2026, 8, 8),
        description: 'Local market',
        category: 'groceries',
        type: TxType.expense,
        amount: 1560,
      ),
      Transaction(
        id: 't10',
        date: DateTime(2026, 8, 7),
        description: 'Movie tickets',
        category: 'entertainment',
        type: TxType.expense,
        amount: 800,
      ),
      Transaction(
        id: 't11',
        date: DateTime(2026, 8, 6),
        description: 'Goa Trip - Hotel',
        category: 'travel',
        type: TxType.expense,
        amount: 9000,
        split: true,
        participants: 3,
      ),
      Transaction(
        id: 't12',
        date: DateTime(2026, 8, 5),
        description: 'Pharmacy',
        category: 'health',
        type: TxType.expense,
        amount: 1200,
      ),
      Transaction(
        id: 't13',
        date: DateTime(2026, 8, 3),
        description: 'Team dinner',
        category: 'dining',
        type: TxType.expense,
        amount: 2550,
      ),
      Transaction(
        id: 't14',
        date: DateTime(2026, 8, 1),
        description: 'Metro card recharge',
        category: 'transport',
        type: TxType.expense,
        amount: 300,
      ),
    ];
    debts = [
      Debt(
        id: 'd1',
        creditor: 'HDFC Credit Card',
        category: 'Credit Card',
        total: 45000,
        balance: 28000,
        due: DateTime(2026, 9, 5),
      ),
      Debt(
        id: 'd2',
        creditor: 'Personal Loan - Priya',
        category: 'Personal',
        total: 20000,
        balance: 20000,
        due: DateTime(2026, 12, 1),
      ),
      Debt(
        id: 'd3',
        creditor: 'Laptop EMI',
        category: 'EMI',
        total: 60000,
        balance: 15000,
        due: DateTime(2026, 8, 28),
      ),
    ];
  }

  // ================= navigation =================

  void doLogin() {
    screen = AppScreen.app;
    notifyListeners();
  }

  void goLogin() {
    screen = AppScreen.login;
    notifyListeners();
  }

  void goSignup() {
    screen = AppScreen.signup;
    notifyListeners();
  }

  void goOnboarding() {
    screen = AppScreen.onboarding;
    onbStep = OnbStep.categories;
    notifyListeners();
  }

  void goOnbStep1() {
    onbStep = OnbStep.persona;
    notifyListeners();
  }

  void finishOnboarding() {
    screen = AppScreen.app;
    notifyListeners();
  }

  void setTab(AppTab t) {
    tab = t;
    notifyListeners();
  }

  void toggleDark() {
    dark = !dark;
    notifyListeners();
  }

  void toggleShowPw() {
    showPw = !showPw;
    notifyListeners();
  }

  void toggleOnbCategory(String key) {
    onbSelected = {...onbSelected, key: !(onbSelected[key] ?? false)};
    notifyListeners();
  }

  void setPersona(String key) {
    persona = key;
    notifyListeners();
  }

  // ================= computed: home =================

  double get balance =>
      _startingBalance +
      transactions.fold<double>(
        0,
        (a, t) => a + (t.type == TxType.income ? t.amount : -t.amount),
      );

  double get income => transactions
      .where((t) => t.type == TxType.income)
      .fold(0, (a, t) => a + t.amount);

  double get expense => transactions
      .where((t) => t.type == TxType.expense)
      .fold(0, (a, t) => a + t.amount);

  Map<String, double> get categoryTotals {
    final totals = <String, double>{};
    for (final t in transactions.where((t) => t.type == TxType.expense)) {
      totals[t.category] = (totals[t.category] ?? 0) + t.amount;
    }
    return totals;
  }

  /// (category, amount) pairs sorted by spend, descending — used for both
  /// the donut chart segments and the top-5 legend.
  List<MapEntry<String, double>> get categorySpendFull {
    final totals = categoryTotals;
    final entries = totals.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return entries;
  }

  List<Transaction> get _allTxSorted {
    final list = [...transactions]..sort((a, b) => b.date.compareTo(a.date));
    return list;
  }

  List<Transaction> get recentTx => _allTxSorted.take(5).toList();

  bool get hasOverBudget => budgetRows.any((b) => b.over);

  BudgetRow? get overBudgetRow {
    for (final b in budgetRows) {
      if (b.over) return b;
    }
    return null;
  }

  String get overBudgetText => overBudgetRow != null
      ? 'Over budget on ${overBudgetRow!.category.label}'
      : '';

  double get totalDebt => debts.fold(0, (a, d) => a + d.balance);

  // ================= computed: budgets =================

  List<BudgetRow> get budgetRows {
    final totals = categoryTotals;
    return budgets.entries.map((e) {
      final cat = categoryFor(e.key);
      final limit = e.value;
      final spent = totals[e.key] ?? 0;
      final pct = limit > 0 ? (spent / limit * 100).clamp(0, 100) : 0.0;
      return BudgetRow(
        category: cat,
        limit: limit,
        spent: spent,
        pct: pct.toDouble(),
        over: spent > limit,
      );
    }).toList();
  }

  double get totalBudgetLimit => budgets.values.fold(0, (a, b) => a + b);

  double get totalBudgetSpent {
    final totals = categoryTotals;
    return budgets.keys.fold(0, (a, k) => a + (totals[k] ?? 0));
  }

  double get totalBudgetPct => totalBudgetLimit <= 0
      ? 0
      : (totalBudgetSpent / totalBudgetLimit * 100).clamp(0, 100);

  void setBudgetLimit(String key, double value) {
    budgets = {...budgets, key: value};
    notifyListeners();
  }

  // ================= computed: transactions tab =================

  List<TxGroup> get groupedTx {
    final q = search.trim().toLowerCase();
    final filtered = _allTxSorted.where((t) {
      final matchesFilter =
          txFilter == 'all' ||
          (txFilter == 'expense' && t.type == TxType.expense) ||
          (txFilter == 'income' && t.type == TxType.income);
      final matchesSearch =
          q.isEmpty ||
          t.description.toLowerCase().contains(q) ||
          categoryFor(t.category).label.toLowerCase().contains(q);
      return matchesFilter && matchesSearch;
    }).toList();

    final byDate = <String, List<Transaction>>{};
    for (final t in filtered) {
      final key = t.date.toIso8601String().substring(0, 10);
      (byDate[key] ??= []).add(t);
    }
    final keys = byDate.keys.toList()..sort((a, b) => b.compareTo(a));
    return keys
        .map(
          (k) => TxGroup(
            label: formatDateGroup(byDate[k]!.first.date),
            items: byDate[k]!,
          ),
        )
        .toList();
  }

  void setSearch(String value) {
    search = value;
    notifyListeners();
  }

  void setTxFilter(String value) {
    txFilter = value;
    notifyListeners();
  }

  // ================= computed: debts =================

  double debtPct(Debt d) => d.total <= 0
      ? 0
      : ((d.total - d.balance) / d.total * 100).roundToDouble();

  // ================= add/edit transaction =================

  void openAddNew() {
    showAdd = true;
    editingId = null;
    form = TransactionFormData(date: DateTime(2026, 8, 16));
    notifyListeners();
  }

  void openEdit(String id) {
    final t = transactions.firstWhere((x) => x.id == id);
    showAdd = true;
    editingId = id;
    form = TransactionFormData(
      amount: _trimNum(t.amount),
      description: t.description,
      category: t.category,
      date: t.date,
      type: t.type,
      repeat: false,
      split: t.split,
      participants: (t.participants ?? 2).toString(),
    );
    notifyListeners();
  }

  static String _trimNum(double n) =>
      n == n.roundToDouble() ? n.round().toString() : n.toString();

  void closeAdd() {
    showAdd = false;
    notifyListeners();
  }

  void setFormAmount(String v) {
    form = form.copyWith(amount: v.replaceAll(RegExp(r'[^0-9.]'), ''));
    notifyListeners();
  }

  void setFormDescription(String v) {
    form = form.copyWith(description: v);
    notifyListeners();
  }

  void setFormCategory(String key) {
    form = form.copyWith(category: key);
    notifyListeners();
  }

  void setFormDate(DateTime d) {
    form = form.copyWith(date: d);
    notifyListeners();
  }

  void setFormType(TxType t) {
    form = form.copyWith(type: t);
    notifyListeners();
  }

  void toggleFormRepeat() {
    form = form.copyWith(repeat: !form.repeat);
    notifyListeners();
  }

  void toggleFormSplit() {
    form = form.copyWith(split: !form.split);
    notifyListeners();
  }

  void setFormParticipants(String v) {
    form = form.copyWith(participants: v);
    notifyListeners();
  }

  double get splitPerPerson {
    final amount = double.tryParse(form.amount) ?? 0;
    final participants = double.tryParse(form.participants) ?? 1;
    return participants == 0 ? 0 : amount / participants;
  }

  void saveTransaction() {
    final amount = double.tryParse(form.amount) ?? 0;
    if (amount <= 0 || form.description.trim().isEmpty) {
      _showToast('Add an amount and description');
      return;
    }
    if (editingId != null) {
      transactions = transactions.map((t) {
        if (t.id != editingId) return t;
        return t.copyWith(
          amount: amount,
          description: form.description,
          category: form.category,
          date: form.date,
          type: form.type,
          split: form.split,
          participants: form.split ? int.tryParse(form.participants) : null,
        );
      }).toList();
      showAdd = false;
      _showToast('Transaction updated');
    } else {
      final id = 't${DateTime.now().millisecondsSinceEpoch}';
      transactions = [
        Transaction(
          id: id,
          amount: amount,
          description: form.description,
          category: form.category,
          date: form.date,
          type: form.type,
          split: form.split,
          participants: form.split ? int.tryParse(form.participants) : null,
        ),
        ...transactions,
      ];
      showAdd = false;
      _showToast('Transaction added');
    }
  }

  void deleteEditing() {
    transactions = transactions.where((t) => t.id != editingId).toList();
    showAdd = false;
    _showToast('Transaction deleted');
  }

  // ================= repayment =================

  void openRepay(String debtId) {
    repayFor = debtId;
    repayAmount = '';
    notifyListeners();
  }

  void setRepayAmount(String v) {
    repayAmount = v.replaceAll(RegExp(r'[^0-9.]'), '');
    notifyListeners();
  }

  void closeRepay() {
    repayFor = null;
    notifyListeners();
  }

  Debt? get repayForDebt =>
      repayFor == null ? null : debts.firstWhere((d) => d.id == repayFor);

  String get repayForLabel {
    final d = repayForDebt;
    if (d == null) return '';
    return '${d.creditor} · balance ${formatAmount(d.balance)}';
  }

  void submitRepay() {
    final amount = double.tryParse(repayAmount) ?? 0;
    if (amount <= 0) return;
    debts = debts
        .map(
          (d) => d.id == repayFor
              ? d.copyWith(balance: (d.balance - amount).clamp(0, d.total))
              : d,
        )
        .toList();
    repayFor = null;
    _showToast('Repayment recorded');
  }

  // ================= import statement =================

  void openImport() {
    showImport = true;
    importStep = ImportStep.idle;
    notifyListeners();
  }

  void closeImport() {
    showImport = false;
    notifyListeners();
  }

  Future<void> startUpload() async {
    importStep = ImportStep.uploading;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 1200));
    if (importStep != ImportStep.uploading) {
      return; // sheet was closed meanwhile
    }
    importStep = ImportStep.review;
    stagedRows = [
      StagedRow(
        description: 'AMAZON RETAIL',
        date: DateTime(2026, 8, 16),
        amount: 1499,
        category: 'shopping',
        selected: true,
      ),
      StagedRow(
        description: 'SWIGGY ORDER',
        date: DateTime(2026, 8, 15),
        amount: 540,
        category: 'dining',
        selected: true,
      ),
      StagedRow(
        description: 'IRCTC TICKET',
        date: DateTime(2026, 8, 14),
        amount: 1200,
        category: 'travel',
        selected: true,
      ),
      StagedRow(
        description: 'ATM WDL',
        date: DateTime(2026, 8, 13),
        amount: 5000,
        category: 'other',
        selected: false,
      ),
    ];
    notifyListeners();
  }

  void toggleStagedRow(int index) {
    final rows = [...stagedRows!];
    rows[index] = rows[index].copyWith(selected: !rows[index].selected);
    stagedRows = rows;
    notifyListeners();
  }

  int get selectedStagedCount =>
      stagedRows?.where((r) => r.selected).length ?? 0;

  String get confirmImportLabel =>
      'Add $selectedStagedCount transaction${selectedStagedCount == 1 ? '' : 's'}';

  void confirmImport() {
    final rows = stagedRows!.where((r) => r.selected).toList();
    lastImportedCount = rows.length;
    final now = DateTime.now().millisecondsSinceEpoch;
    transactions = [
      for (var i = 0; i < rows.length; i++)
        Transaction(
          id: 'imp$now$i',
          amount: rows[i].amount,
          description: rows[i].description,
          category: rows[i].category,
          date: rows[i].date,
          type: TxType.expense,
        ),
      ...transactions,
    ];
    importStep = ImportStep.done;
    notifyListeners();
  }

  // ================= settings =================

  void toggleLock() {
    appLockOn = !appLockOn;
    notifyListeners();
  }

  void toggleBio() {
    bioOn = !bioOn;
    notifyListeners();
  }

  void toggleDigest() {
    digestOn = !digestOn;
    notifyListeners();
  }

  void setCurrency(String c) {
    currency = c;
    notifyListeners();
  }

  void removeUserCategory(String key) {
    userCategories = userCategories.where((k) => k != key).toList();
    notifyListeners();
  }

  void logout() {
    screen = AppScreen.login;
    notifyListeners();
  }

  // ================= toast =================

  void _showToast(String msg) {
    toast = msg;
    _toastToken++;
    final myToken = _toastToken;
    notifyListeners();
    Future.delayed(const Duration(milliseconds: 2200), () {
      if (_toastToken == myToken) {
        toast = null;
        notifyListeners();
      }
    });
  }
}

class BudgetRow {
  final ExpenseCategory category;
  final double limit;
  final double spent;
  final double pct;
  final bool over;
  const BudgetRow({
    required this.category,
    required this.limit,
    required this.spent,
    required this.pct,
    required this.over,
  });
}

class TxGroup {
  final String label;
  final List<Transaction> items;
  const TxGroup({required this.label, required this.items});
}
