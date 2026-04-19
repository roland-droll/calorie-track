import 'dart:math';

/// Kalorien-Berechnungen (BMR, TDEE, Ziele)
class CalorieCalculator {
  /// BMR nach Mifflin-St Jeor Formel
  /// Männer: 10 × Gewicht(kg) + 6.25 × Größe(cm) - 5 × Alter + 5
  /// Frauen: 10 × Gewicht(kg) + 6.25 × Größe(cm) - 5 × Alter - 161
  static int calculateBMR({
    required String gender,
    required int age,
    required int heightCm,
    required double weightKg,
  }) {
    double bmr = (10 * weightKg) + (6.25 * heightCm) - (5 * age);
    
    if (gender.toLowerCase() == 'male' || gender.toLowerCase() == 'männlich') {
      bmr += 5;
    } else {
      bmr -= 161;
    }
    
    return bmr.round();
  }
  
  /// TDEE (Total Daily Energy Expenditure)
  /// BMR × Aktivitätsfaktor
  /// Wir verwenden einen konservativen Faktor für Gewichtsabnahme-Apps
  static int calculateTDEE(int bmr, {ActivityLevel level = ActivityLevel.sedentary}) {
    return (bmr * level.factor).round();
  }
  
  /// Kalorienziel für Gewichtsabnahme
  /// TDEE - 500 kcal = ca. 0.5 kg pro Woche
  static int calculateWeightLossGoal(int tdee, {double weeklyLossKg = 0.5}) {
    // 1 kg Fett = ca. 7700 kcal
    // 0.5 kg/Woche = 3850 kcal/Woche = 550 kcal/Tag
    int dailyDeficit = (weeklyLossKg * 7700 / 7).round();
    return tdee - dailyDeficit;
  }
  
  /// Kalorienziel für Gewichtszunahme
  /// TDEE + 300-500 kcal = ca. 0.25-0.5 kg pro Woche
  static int calculateWeightGainGoal(int tdee, {double weeklyGainKg = 0.25}) {
    int dailySurplus = (weeklyGainKg * 7700 / 7).round();
    return tdee + dailySurplus;
  }
  
  /// Empfohlene Makronährstoff-Verteilung
  /// Für Gewichtsabnahme: 30% Protein, 40% Carbs, 30% Fett
  static Macros calculateRecommendedMacros(int calorieGoal, {GoalType goal = GoalType.loseWeight}) {
    switch (goal) {
      case GoalType.loseWeight:
        return Macros(
          protein: ((calorieGoal * 0.30) / 4).round(), // 4 kcal/g
          carbs: ((calorieGoal * 0.40) / 4).round(),   // 4 kcal/g
          fat: ((calorieGoal * 0.30) / 9).round(),     // 9 kcal/g
        );
      case GoalType.maintain:
        return Macros(
          protein: ((calorieGoal * 0.25) / 4).round(),
          carbs: ((calorieGoal * 0.45) / 4).round(),
          fat: ((calorieGoal * 0.30) / 9).round(),
        );
      case GoalType.gainWeight:
        return Macros(
          protein: ((calorieGoal * 0.30) / 4).round(),
          carbs: ((calorieGoal * 0.45) / 4).round(),
          fat: ((calorieGoal * 0.25) / 9).round(),
        );
    }
  }
  
  /// Berechnet, wie viele Wochen bis zum Zielgewicht
  static int estimateWeeksToGoal({
    required double currentWeight,
    required double targetWeight,
    required double weeklyChange,
  }) {
    double weightDiff = (targetWeight - currentWeight).abs();
    return (weightDiff / weeklyChange).ceil();
  }
  
  /// Berechnet verbrannte Kalorien durch Sport
  /// MET (Metabolic Equivalent of Task) × Gewicht(kg) × Zeit(h)
  static int calculateCaloriesBurned({
    required ActivityType activity,
    required double weightKg,
    required int durationMinutes,
  }) {
    double durationHours = durationMinutes / 60;
    return (activity.met * weightKg * durationHours).round();
  }
}

/// Aktivitätslevel
enum ActivityLevel {
  sedentary,      // Sitzend, kaum Bewegung
  lightlyActive,  // Leichte Bewegung 1-3x/Woche
  moderatelyActive, // Moderate Bewegung 3-5x/Woche
  veryActive,     // Intensive Bewegung 6-7x/Woche
  extremelyActive; // Sehr intensive Bewegung, körperliche Arbeit
  
  double get factor {
    switch (this) {
      case ActivityLevel.sedentary:
        return 1.2;
      case ActivityLevel.lightlyActive:
        return 1.375;
      case ActivityLevel.moderatelyActive:
        return 1.55;
      case ActivityLevel.veryActive:
        return 1.725;
      case ActivityLevel.extremelyActive:
        return 1.9;
    }
  }
  
  String get displayName {
    switch (this) {
      case ActivityLevel.sedentary:
        return 'Sitzend';
      case ActivityLevel.lightlyActive:
        return 'Leicht aktiv';
      case ActivityLevel.moderatelyActive:
        return 'Moderat aktiv';
      case ActivityLevel.veryActive:
        return 'Sehr aktiv';
      case ActivityLevel.extremelyActive:
        return 'Extrem aktiv';
    }
  }
}

/// Ziel-Typen
enum GoalType {
  loseWeight,
  maintain,
  gainWeight;
  
  String get displayName {
    switch (this) {
      case GoalType.loseWeight:
        return 'Abnehmen';
      case GoalType.maintain:
        return 'Gewicht halten';
      case GoalType.gainWeight:
        return 'Zunehmen';
    }
  }
  
  String get description {
    switch (this) {
      case GoalType.loseWeight:
        return 'Gesundes Tempo: 0,5 kg pro Woche';
      case GoalType.maintain:
        return 'Aktuelles Gewicht beibehalten';
      case GoalType.gainWeight:
        return 'Kontrolliert zunehmen';
    }
  }
}

/// Makronährstoffe
class Macros {
  final int protein;
  final int carbs;
  final int fat;
  
  Macros({
    required this.protein,
    required this.carbs,
    required this.fat,
  });
  
  int get totalCalories => (protein * 4) + (carbs * 4) + (fat * 9);
  
  double get proteinPercent => (protein * 4) / totalCalories * 100;
  double get carbsPercent => (carbs * 4) / totalCalories * 100;
  double get fatPercent => (fat * 9) / totalCalories * 100;
}

/// Aktivitäts-Typen mit MET-Werten
enum ActivityType {
  walking(met: 3.5),
  running(met: 9.8),
  cycling(met: 7.5),
  swimming(met: 8.0),
  yoga(met: 2.5),
  strengthTraining(met: 5.0),
  hiit(met: 11.0),
  dancing(met: 5.5),
  hiking(met: 6.0),
  tennis(met: 7.3),
  soccer(met: 7.0),
  basketball(met: 6.5);
  
  final double met;
  
  const ActivityType({required this.met});
  
  String get displayName {
    switch (this) {
      case ActivityType.walking:
        return 'Spazieren/Walking';
      case ActivityType.running:
        return 'Laufen/Joggen';
      case ActivityType.cycling:
        return 'Radfahren';
      case ActivityType.swimming:
        return 'Schwimmen';
      case ActivityType.yoga:
        return 'Yoga';
      case ActivityType.strengthTraining:
        return 'Krafttraining';
      case ActivityType.hiit:
        return 'HIIT';
      case ActivityType.dancing:
        return 'Tanzen';
      case ActivityType.hiking:
        return 'Wandern';
      case ActivityType.tennis:
        return 'Tennis';
      case ActivityType.soccer:
        return 'Fußball';
      case ActivityType.basketball:
        return 'Basketball';
    }
  }
  
  String get icon {
    switch (this) {
      case ActivityType.walking:
        return '🚶';
      case ActivityType.running:
        return '🏃';
      case ActivityType.cycling:
        return '🚴';
      case ActivityType.swimming:
        return '🏊';
      case ActivityType.yoga:
        return '🧘';
      case ActivityType.strengthTraining:
        return '🏋️';
      case ActivityType.hiit:
        return '🔥';
      case ActivityType.dancing:
        return '💃';
      case ActivityType.hiking:
        return '🥾';
      case ActivityType.tennis:
        return '🎾';
      case ActivityType.soccer:
        return '⚽';
      case ActivityType.basketball:
        return '🏀';
    }
  }
}
