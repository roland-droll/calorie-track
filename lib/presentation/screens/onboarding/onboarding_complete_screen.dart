import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/bmi_calculator.dart';
import '../../../core/utils/calorie_calculator.dart';
import '../dashboard/dashboard_screen.dart';

class OnboardingCompleteScreen extends StatelessWidget {
  final String name;
  final int calorieGoal;
  final double bmi;
  final BMICategory bmiCategory;
  final double currentWeight;
  final double targetWeight;
  final Macros macros;

  const OnboardingCompleteScreen({
    super.key,
    required this.name,
    required this.calorieGoal,
    required this.bmi,
    required this.bmiCategory,
    required this.currentWeight,
    required this.targetWeight,
    required this.macros,
  });

  @override
  Widget build(BuildContext context) {
    final weightDiff = (targetWeight - currentWeight).abs();
    final isLosing = targetWeight < currentWeight;

    return Scaffold(
      backgroundColor: EmeraldTheme.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              
              // Success Icon
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.celebration,
                  size: 50,
                  color: AppColors.success,
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Title
              Text(
                AppStrings.onboardingCompleteTitle,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: EmeraldTheme.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              
              const SizedBox(height: 8),
              
              // Subtitle
              Text(
                AppStrings.basedOnYourData,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: EmeraldTheme.textSecondary,
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Summary Card
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: EmeraldTheme.surface,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    // Calorie Goal
                    Text(
                      AppStrings.yourDailyGoal,
                      style: TextStyle(
                        color: EmeraldTheme.textSecondary,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '$calorieGoal',
                      style: TextStyle(
                        color: EmeraldTheme.primary,
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      AppStrings.kcalPerDay,
                      style: TextStyle(
                        color: EmeraldTheme.textSecondary,
                        fontSize: 16,
                      ),
                    ),
                    
                    const SizedBox(height: 24),
                    
                    const Divider(color: Colors.white12),
                    
                    const SizedBox(height: 16),
                    
                    // BMI
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '${AppStrings.bmi}: ',
                          style: TextStyle(
                            color: EmeraldTheme.textSecondary,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          '${bmi.toStringAsFixed(1)}',
                          style: TextStyle(
                            color: EmeraldTheme.textPrimary,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          ' (${bmiCategory.displayName})',
                          style: TextStyle(
                            color: Color(BMICalculator.getCategoryColor(bmiCategory)),
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 8),
                    
                    // Weight Goal
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '${AppStrings.goal}: ',
                          style: TextStyle(
                            color: EmeraldTheme.textSecondary,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          '${targetWeight.toStringAsFixed(1)} kg',
                          style: TextStyle(
                            color: EmeraldTheme.textPrimary,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (weightDiff > 0)
                          Text(
                            ' (${isLosing ? '-' : '+'}$weightDiff kg)',
                            style: TextStyle(
                              color: isLosing ? AppColors.success : AppColors.info,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                      ],
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Macros
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _MacroItem(label: 'Protein', value: '${macros.protein}g'),
                        _MacroItem(label: 'Carbs', value: '${macros.carbs}g'),
                        _MacroItem(label: 'Fett', value: '${macros.fat}g'),
                      ],
                    ),
                  ],
                ),
              ),
              
              const Spacer(),
              
              // Start App Button
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(
                      builder: (context) => const DashboardScreen(),
                    ),
                    (route) => false,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: EmeraldTheme.primary,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      AppStrings.startApp,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.rocket_launch),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MacroItem extends StatelessWidget {
  final String label;
  final String value;

  const _MacroItem({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            color: EmeraldTheme.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: EmeraldTheme.textSecondary,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
