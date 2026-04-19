import 'package:drift/drift.dart';

@DataClassName('Meal')
class Meals extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get dailyLogId => integer()();
  TextColumn get mealType => text()(); // 'breakfast', 'lunch', 'dinner', 'snack'
  TextColumn get name => text()();
  TextColumn get photoPath => text().nullable()();
  IntColumn get calories => integer()();
  RealColumn get protein => real()();
  RealColumn get carbs => real()();
  RealColumn get fat => real()();
  RealColumn get portionSize => real()();
  TextColumn get portionUnit => text()(); // 'g', 'ml', 'piece', 'portion'
  DateTimeColumn get loggedAt => dateTime().withDefault(currentDateAndTime)();
  TextColumn get notes => text().nullable()();
}
