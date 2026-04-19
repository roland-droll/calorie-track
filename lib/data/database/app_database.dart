import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

import 'tables/users_table.dart';
import 'tables/daily_logs_table.dart';
import 'tables/meals_table.dart';
import 'tables/food_items_table.dart';
import 'tables/weight_entries_table.dart';
import 'tables/water_entries_table.dart';
import 'tables/activities_table.dart';
import 'tables/streaks_table.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [
  Users,
  DailyLogs,
  Meals,
  FoodItems,
  WeightEntries,
  WaterEntries,
  Activities,
  Streaks,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'calorie_track_db',
      native: const DriftNativeOptions(
        databaseDirectory: getApplicationSupportDirectory,
      ),
    );
  }
}
