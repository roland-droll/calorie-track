import 'package:drift/drift.dart';

@DataClassName('WaterEntry')
class WaterEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get loggedAt => dateTime().withDefault(currentDateAndTime)();
  IntColumn get glasses => integer()();
}
