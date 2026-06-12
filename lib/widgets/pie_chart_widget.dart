import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:provider/provider.dart';
import '../providers/transaction_provider.dart';
import '../utils/constants.dart';

class PieChartWidget extends StatefulWidget {
  const PieChartWidget({super.key});
  @override
  State<PieChartWidget> createState() => _PieChartWidgetState();
}

class _PieChartWidgetState extends State<PieChartWidget> {
  int _touched = -1;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TransactionProvider>();
    final breakdown = provider.getCategoryBreakdown();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (breakdown.isEmpty) {
      return Container(
        height: 200,
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E1E1E) : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Center(
          child: Text('Add expenses to see chart', style: TextStyle(color: Colors.grey)),
        ),
      );
    }

    final entries = breakdown.entries.toList();
    final total = entries.fold<double>(0, (s, e) => s + e.value);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: isDark ? [] : [BoxShadow(color: Colors.grey.shade200, blurRadius: 10)],
      ),
      child: Column(
        children: [
          SizedBox(
            height: 200,
            child: PieChart(
              PieChartData(
                pieTouchData: PieTouchData(
                  touchCallback: (FlTouchEvent event, PieTouchResponse? response) {
                    setState(() {
                      if (response == null || response.touchedSection == null) {
                        _touched = -1;
                        return;
                      }
                      _touched = response.touchedSection!.touchedSectionIndex;
                    });
                  },
                ),
                sections: entries.asMap().entries.map((entry) {
                  final i = entry.key;
                  final cat = entry.value.key;
                  final val = entry.value.value;
                  final isTouched = i == _touched;
                  final pct = '%';
                  return PieChartSectionData(
                    color: AppCategories.colors[cat] ?? Colors.grey,
                    value: val,
                    title: pct,
                    radius: isTouched ? 80 : 65,
                    titleStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
                  );
                }).toList(),
                centerSpaceRadius: 40,
                sectionsSpace: 2,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 8,
            children: entries.map((entry) {
              final color = AppCategories.colors[entry.key] ?? Colors.grey;
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(width: 10, height: 10, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
                  const SizedBox(width: 4),
                  Text(entry.key, style: const TextStyle(fontSize: 11)),
                ],
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
