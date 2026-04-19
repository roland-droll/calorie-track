import 'package:drift/drift.dart';

@DataClassName('User')
class Users extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get gender => text()(); // 'male', 'female'
  IntColumn get age => integer()();
  IntColumn get heightCm => integer()();
  RealColumn get currentWeight => real()();
  RealColumn get targetWeight => real()();
  RealColumn get bmi => real()();
  TextColumn get bmiCategory => text()(); // 'underweight', 'normal', 'overweight', 'obese'
  IntColumn get bmr => integer()();
  IntColumn get tdee => integer()();
  IntColumn get dailyCalorieGoal => integer()();
  TextColumn get goalType => text()(); // 'lose', 'maintain', 'gain'
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}
