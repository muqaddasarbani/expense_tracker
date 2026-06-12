import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/transaction_provider.dart';
import '../utils/constants.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<TransactionProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          const _SectionHeader('Appearance'),
          SwitchListTile(
            title: const Text('Dark Mode'),
            subtitle: const Text('Switch between light and dark theme'),
            secondary: const Icon(Icons.dark_mode),
            value: p.isDarkMode,
            onChanged: (_) => p.toggleTheme(),
          ),
          const Divider(),
          const _SectionHeader('Currency'),
          ...AppCurrencies.symbols.entries.map((e) => ListTile(
                leading: Icon(
                  p.currency == e.key ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                  color: p.currency == e.key ? Theme.of(context).colorScheme.primary : Colors.grey,
                ),
                title: Text('  ()'),
                onTap: () => p.setCurrency(e.key),
              )),
          const Divider(),
          const _SectionHeader('About'),
          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Expense Tracker'),
            subtitle: Text('v1.0.0 - Built with Flutter'),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader(this.title);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Text(title,
          style: TextStyle(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.bold, fontSize: 13)),
    );
  }
}
