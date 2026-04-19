import 'package:drift/drift.dart';

@DataClassName('WeightEntry')
class WeightEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  RealColumn get weight => real()();
  DateTimeColumn get measuredAt => dateTime().withDefault(currentDateAndTime)();
  TextColumn get notes => text().nullable()();
}
