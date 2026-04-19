import 'package:drift/drift.dart';

@DataClassName('DailyLog')
class DailyLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get date => dateTime()();
  IntColumn get calorieGoal => integer()();
  IntColumn get caloriesConsumed => integer().withDefault(const Constant(0))();
  RealColumn get proteinConsumed => real().withDefault(const Constant(0))();
  RealColumn get carbsConsumed => real().withDefault(const Constant(0))();
  RealColumn get fatConsumed => real().withDefault(const Constant(0))();
  IntColumn get waterGlasses => integer().withDefault(const Constant(0))();
  IntColumn get caloriesBurned => integer().withDefault(const Constant(0))();
  BoolColumn get goalMet => boolean().withDefault(const Constant(false))();
  
  @override
  List<String> get customConstraints => [
    'UNIQUE(date)',
  ];
}
