import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/calorie_calculator.dart';
import '../../../core/utils/bmi_calculator.dart';
import 'onboarding_complete_screen.dart';

class GoalsScreen extends StatefulWidget {
  final String name;
  final String gender;
  final int age;
  final int height;
  final int weight;

  const GoalsScreen({
    super.key,
    required this.name,
    required this.gender,
    required this.age,
    required this.height,
    required this.weight,
  });

  @override
  State<GoalsScreen> createState() => _GoalsScreenState();
}

class _GoalsScreenState extends State<GoalsScreen> {
  GoalType _selectedGoal = GoalType.loseWeight;
  int _targetWeight = 75;

  @override
  void initState() {
    super.initState();
    _targetWeight = widget.weight - 10; // Default: 10kg weniger
  }

  @override
  Widget build(BuildContext context) {
    final weeksToGoal = CalorieCalculator.estimateWeeksToGoal(
      currentWeight: widget.weight.toDouble(),
      targetWeight: _targetWeight.toDouble(),
      weeklyChange: 0.5,
    );

    return Scaffold(
      backgroundColor: EmeraldTheme.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: EmeraldTheme.textPrimary),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Text(
                AppStrings.goalsTitle,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: EmeraldTheme.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              
              const SizedBox(height: 8),
              
              // Progress indicator
              LinearProgressIndicator(
                value: 0.66,
                backgroundColor: EmeraldTheme.surfaceLight,
                valueColor: AlwaysStoppedAnimation<Color>(EmeraldTheme.primary),
              ),
              
              const SizedBox(height: 32),
              
              // Goal Selection
              Text(
                AppStrings.whatDoYouWant,
                style: TextStyle(
                  color: EmeraldTheme.textSecondary,
                  fontSize: 16,
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Goal Cards
              _GoalCard(
                icon: Icons.trending_down,
                title: AppStrings.loseWeight,
                description: AppStrings.loseWeightDesc,
                isSelected: _selectedGoal == GoalType.loseWeight,
                onTap: () => setState(() => _selectedGoal = GoalType.loseWeight),
              ),
              
              const SizedBox(height: 12),
              
              _GoalCard(
                icon: Icons.balance,
                title: AppStrings.maintainWeight,
                description: AppStrings.maintainWeightDesc,
                isSelected: _selectedGoal == GoalType.maintain,
                onTap: () => setState(() => _selectedGoal = GoalType.maintain),
              ),
              
              const SizedBox(height: 12),
              
              _GoalCard(
                icon: Icons.trending_up,
                title: AppStrings.gainWeight,
                description: AppStrings.gainWeightDesc,
                isSelected: _selectedGoal == GoalType.gainWeight,
                onTap: () => setState(() => _selectedGoal = GoalType.gainWeight),
              ),
              
              const SizedBox(height: 32),
              
              // Target Weight (only for lose/gain)
              if (_selectedGoal != GoalType.maintain) ...[
                Text(
                  AppStrings.targetWeight,
                  style: TextStyle(
                    color: EmeraldTheme.textSecondary,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: EmeraldTheme.surface,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Text(
                        '$_targetWeight ${AppStrings.kg}',
                        style: TextStyle(
                          color: EmeraldTheme.textPrimary,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Slider(
                        value: _targetWeight.toDouble(),
                        min: (_selectedGoal == GoalType.loseWeight) 
                            ? (widget.weight - 50).clamp(40, 200).toDouble()
                            : widget.weight.toDouble(),
                        max: (_selectedGoal == GoalType.loseWeight)
                            ? widget.weight.toDouble()
                            : (widget.weight + 30).clamp(40, 200).toDouble(),
                        activeColor: EmeraldTheme.primary,
                        inactiveColor: EmeraldTheme.surfaceLight,
                        onChanged: (value) {
                          setState(() => _targetWeight = value.round());
                        },
                      ),
                      if (_selectedGoal == GoalType.loseWeight)
                        Text(
                          '${AppStrings.reachedIn} $weeksToGoal ${AppStrings.weeks} 🎯',
                          style: TextStyle(
                            color: AppColors.success,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 32),
              ],
              
              // Set Goal Button
              ElevatedButton(
                onPressed: _onSetGoal,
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
                      AppStrings.setGoal,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onSetGoal() {
    // Calculate all values
    final bmr = CalorieCalculator.calculateBMR(
      gender: widget.gender,
      age: widget.age,
      heightCm: widget.height,
      weightKg: widget.weight.toDouble(),
    );

    final tdee = CalorieCalculator.calculateTDEE(bmr);

    final calorieGoal = _selectedGoal == GoalType.loseWeight
        ? CalorieCalculator.calculateWeightLossGoal(tdee)
        : _selectedGoal == GoalType.gainWeight
            ? CalorieCalculator.calculateWeightGainGoal(tdee)
            : tdee;

    final bmi = BMICalculator.calculate(widget.weight.toDouble(), widget.height);
    final bmiCategory = BMICalculator.getCategory(bmi);

    final macros = CalorieCalculator.calculateRecommendedMacros(
      calorieGoal,
      goal: _selectedGoal,
    );

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => OnboardingCompleteScreen(
          name: widget.name,
          calorieGoal: calorieGoal,
          bmi: bmi,
          bmiCategory: bmiCategory,
          currentWeight: widget.weight.toDouble(),
          targetWeight: _selectedGoal == GoalType.maintain 
              ? widget.weight.toDouble() 
              : _targetWeight.toDouble(),
          macros: macros,
        ),
      ),
    );
  }
}

class _GoalCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final bool isSelected;
  final VoidCallback onTap;

  const _GoalCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? EmeraldTheme.primary.withOpacity(0.2) : EmeraldTheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? EmeraldTheme.primary : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isSelected ? EmeraldTheme.primary : EmeraldTheme.surfaceLight,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                color: isSelected ? Colors.white : EmeraldTheme.textSecondary,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: EmeraldTheme.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: TextStyle(
                      color: EmeraldTheme.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check_circle,
                color: EmeraldTheme.primary,
              ),
          ],
        ),
      ),
    );
  }
}
