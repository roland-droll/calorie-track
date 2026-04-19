import '../constants/app_colors.dart';

/// BMI-Berechnung und Kategorie-Ermittlung
class BMICalculator {
  /// Berechnet den BMI
  /// Formel: Gewicht(kg) / (Größe(m)²)
  static double calculate(double weightKg, int heightCm) {
    double heightM = heightCm / 100;
    return weightKg / (heightM * heightM);
  }
  
  /// Ermittelt die BMI-Kategorie
  static BMICategory getCategory(double bmi) {
    if (bmi < 18.5) return BMICategory.underweight;
    if (bmi < 25) return BMICategory.normal;
    if (bmi < 30) return BMICategory.overweight;
    return BMICategory.obese;
  }
  
  /// Gibt die Farbe für eine BMI-Kategorie zurück
  static int getCategoryColor(BMICategory category) {
    switch (category) {
      case BMICategory.underweight:
        return AppColors.bmiUnderweight.value;
      case BMICategory.normal:
        return AppColors.bmiNormal.value;
      case BMICategory.overweight:
        return AppColors.bmiOverweight.value;
      case BMICategory.obese:
        return AppColors.bmiObese.value;
    }
  }
  
  /// Formatiert den BMI auf 1 Dezimalstelle
  static String format(double bmi) {
    return bmi.toStringAsFixed(1);
  }
  
  /// Berechnet das Idealgewicht für eine normale BMI-Range (18.5-24.9)
  static Map<String, double> calculateIdealWeightRange(int heightCm) {
    double heightM = heightCm / 100;
    double minWeight = 18.5 * heightM * heightM;
    double maxWeight = 24.9 * heightM * heightM;
    return {
      'min': minWeight,
      'max': maxWeight,
    };
  }
  
  /// Berechnet, wie viel Gewicht zu verlieren/gewinnen ist für normalen BMI
  static double calculateWeightToNormal(double currentWeight, int heightCm) {
    double bmi = calculate(currentWeight, heightCm);
    BMICategory category = getCategory(bmi);
    
    if (category == BMICategory.normal) return 0;
    
    var idealRange = calculateIdealWeightRange(heightCm);
    
    if (category == BMICategory.underweight) {
      return idealRange['min']! - currentWeight;
    } else {
      return currentWeight - idealRange['max']!;
    }
  }
}

/// BMI-Kategorien
enum BMICategory {
  underweight,
  normal,
  overweight,
  obese;
  
  String get displayName {
    switch (this) {
      case BMICategory.underweight:
        return 'Untergewicht';
      case BMICategory.normal:
        return 'Normal';
      case BMICategory.overweight:
        return 'Übergewicht';
      case BMICategory.obese:
        return 'Adipositas';
    }
  }
  
  String get description {
    switch (this) {
      case BMICategory.underweight:
        return 'BMI unter 18.5';
      case BMICategory.normal:
        return 'BMI 18.5 - 24.9';
      case BMICategory.overweight:
        return 'BMI 25 - 29.9';
      case BMICategory.obese:
        return 'BMI 30 oder höher';
    }
  }
}
