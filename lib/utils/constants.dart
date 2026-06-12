import 'package:flutter/material.dart';

class AppCategories {
  static const List<String> expense = [
    'Food', 'Transport', 'Bills', 'Shopping',
    'Health', 'Entertainment', 'Education', 'Other'
  ];
  static const List<String> income = [
    'Salary', 'Freelance', 'Business', 'Investment', 'Other'
  ];

  static const Map<String, IconData> icons = {
    'Food': Icons.restaurant,
    'Transport': Icons.directions_car,
    'Bills': Icons.receipt_long,
    'Shopping': Icons.shopping_bag,
    'Health': Icons.medical_services,
    'Entertainment': Icons.movie,
    'Education': Icons.school,
    'Salary': Icons.work,
    'Freelance': Icons.laptop,
    'Business': Icons.business,
    'Investment': Icons.trending_up,
    'Other': Icons.category,
  };

  static const Map<String, Color> colors = {
    'Food': Color(0xFFFF6B6B),
    'Transport': Color(0xFF4ECDC4),
    'Bills': Color(0xFFFFBE0B),
    'Shopping': Color(0xFFFF006E),
    'Health': Color(0xFF8338EC),
    'Entertainment': Color(0xFF3A86FF),
    'Education': Color(0xFF06D6A0),
    'Salary': Color(0xFF2EC4B6),
    'Freelance': Color(0xFFE9C46A),
    'Business': Color(0xFF264653),
    'Investment': Color(0xFF2A9D8F),
    'Other': Color(0xFF95A5A6),
  };
}

class AppCurrencies {
  static const Map<String, String> symbols = {
    'PKR': 'Rs',
    'USD': '\$',
    'AED': 'AED',
  };
}
