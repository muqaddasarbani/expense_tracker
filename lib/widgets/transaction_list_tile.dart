import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import '../models/transaction.dart';
import '../providers/transaction_provider.dart';
import '../utils/constants.dart';
import '../screens/add_transaction_screen.dart';

class TransactionListTile extends StatelessWidget {
  final Transaction transaction;
  const TransactionListTile({super.key, required this.transaction});

  String _formatDate(DateTime date) {
    final months = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
    return ' ';
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<TransactionProvider>();
    final symbol = AppCurrencies.symbols[provider.currency] ?? '';
    final color = AppCategories.colors[transaction.category] ?? Colors.grey;
    final icon = AppCategories.icons[transaction.category] ?? Icons.category;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final amountText = '';
    final subtitleText = ' - ';

    return Slidable(
      endActionPane: ActionPane(
        motion: const DrawerMotion(),
        children: [
          SlidableAction(
            onPressed: (_) => Navigator.push(context,
                MaterialPageRoute(builder: (_) => AddTransactionScreen(existing: transaction))),
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            icon: Icons.edit,
            label: 'Edit',
            borderRadius: const BorderRadius.horizontal(left: Radius.circular(12)),
          ),
          SlidableAction(
            onPressed: (_) {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text('Delete?'),
                  content: const Text('This transaction will be removed.'),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
                    TextButton(
                      onPressed: () { provider.deleteTransaction(transaction.id); Navigator.pop(context); },
                      child: const Text('Delete', style: TextStyle(color: Colors.red)),
                    ),
                  ],
                ),
              );
            },
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            icon: Icons.delete,
            label: 'Delete',
            borderRadius: const BorderRadius.horizontal(right: Radius.circular(12)),
          ),
        ],
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: isDark ? [] : [BoxShadow(color: Colors.grey.shade100, blurRadius: 8)],
        ),
        child: Row(
          children: [
            Container(
              width: 44, height: 44,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(transaction.title,
                      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                      maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 2),
                  Text(subtitleText, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
            Text(amountText,
                style: TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 15,
                  color: transaction.isExpense ? Colors.red : Colors.green,
                )),
          ],
        ),
      ),
    );
  }
}
