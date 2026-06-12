import 'package:hive/hive.dart';

part 'budget.g.dart';

@HiveType(typeId: 1)
class Budget extends HiveObject {
  @HiveField(0)
  late String category;

  @HiveField(1)
  late double limit;

  @HiveField(2)
  late int month;

  @HiveField(3)
  late int year;

  Budget({
    required this.category,
    required this.limit,
    required this.month,
    required this.year,
  });
}
