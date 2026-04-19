import 'package:drift/drift.dart';

@DataClassName('Activity')
class Activities extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get type => text()(); // ActivityType as string
  IntColumn get durationMinutes => integer()();
  IntColumn get caloriesBurned => integer()();
  DateTimeColumn get loggedAt => dateTime().withDefault(currentDateAndTime)();
}
