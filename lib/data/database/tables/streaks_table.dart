import 'package:drift/drift.dart';

@DataClassName('Streak')
class Streaks extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get currentStreak => integer().withDefault(const Constant(0))();
  IntColumn get longestStreak => integer().withDefault(const Constant(0))();
  DateTimeColumn get lastGoalMetDate => dateTime().nullable()();
}
