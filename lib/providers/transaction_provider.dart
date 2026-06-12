import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/transaction.dart';
import '../models/budget.dart';

class TransactionProvider extends ChangeNotifier {
  late Box<Transaction> _transBox;
  late Box<Budget> _budgetBox;
  late Box _settingsBox;

  List<Transaction> _transactions = [];
  List<Budget> _budgets = [];
  String _currency = 'PKR';
  bool _isDarkMode = false;

  List<Transaction> get transactions => _transactions;
  List<Budget> get budgets => _budgets;
  String get currency => _currency;
  bool get isDarkMode => _isDarkMode;

  Future<void> init() async {
    _transBox = Hive.box<Transaction>('transactions');
    _budgetBox = Hive.box<Budget>('budgets');
    _settingsBox = Hive.box('settings');
    _currency = _settingsBox.get('currency', defaultValue: 'PKR');
    _isDarkMode = _settingsBox.get('darkMode', defaultValue: false);
    _loadTransactions();
  }

  void _loadTransactions() {
    _transactions = _transBox.values.toList()
      ..sort((a, b) => b.date.compareTo(a.date));
    _budgets = _budgetBox.values.toList();
    notifyListeners();
  }

  Future<void> addTransaction(Transaction t) async {
    await _transBox.put(t.id, t);
    _loadTransactions();
  }

  Future<void> updateTransaction(Transaction t) async {
    await _transBox.put(t.id, t);
    _loadTransactions();
  }

  Future<void> deleteTransaction(String id) async {
    await _transBox.delete(id);
    _loadTransactions();
  }

  List<Transaction> getMonthlyTransactions({int? month, int? year}) {
    final now = DateTime.now();
    final m = month ?? now.month;
    final y = year ?? now.year;
    return _transactions
        .where((t) => t.date.month == m && t.date.year == y)
        .toList();
  }

  double getTotalIncome({int? month, int? year}) {
    return getMonthlyTransactions(month: month, year: year)
        .where((t) => !t.isExpense)
        .fold(0, (sum, t) => sum + t.amount);
  }

  double getTotalExpense({int? month, int? year}) {
    return getMonthlyTransactions(month: month, year: year)
        .where((t) => t.isExpense)
        .fold(0, (sum, t) => sum + t.amount);
  }

  Map<String, double> getCategoryBreakdown({int? month, int? year}) {
    final Map<String, double> breakdown = {};
    for (var t in getMonthlyTransactions(month: month, year: year)
        .where((t) => t.isExpense)) {
      breakdown[t.category] = (breakdown[t.category] ?? 0) + t.amount;
    }
    return breakdown;
  }

  Future<void> setBudget(Budget b) async {
    final key = '__';
    await _budgetBox.put(key, b);
    _loadTransactions();
  }

  Budget? getBudget(String category, {int? month, int? year}) {
    final now = DateTime.now();
    final m = month ?? now.month;
    final y = year ?? now.year;
    final key = '__';
    return _budgetBox.get(key);
  }

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    _settingsBox.put('darkMode', _isDarkMode);
    notifyListeners();
  }

  void setCurrency(String c) {
    _currency = c;
    _settingsBox.put('currency', c);
    notifyListeners();
  }
}
