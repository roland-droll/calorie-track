import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_colors.dart';
import '../tracking/add_meal_screen.dart';
import '../history/history_screen.dart';
import '../stats/statistics_screen.dart';
import '../profile/profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const _DashboardContent(),
    const AddMealScreen(),
    const HistoryScreen(),
    const StatisticsScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: EmeraldTheme.background,
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: EmeraldTheme.surface,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavItem(
                  icon: Icons.home,
                  label: AppStrings.profile, // Using as Home
                  isSelected: _currentIndex == 0,
                  onTap: () => setState(() => _currentIndex = 0),
                ),
                _NavItem(
                  icon: Icons.add_circle,
                  label: AppStrings.addNew,
                  isSelected: _currentIndex == 1,
                  onTap: () => setState(() => _currentIndex = 1),
                  isLarge: true,
                ),
                _NavItem(
                  icon: Icons.history,
                  label: AppStrings.history,
                  isSelected: _currentIndex == 2,
                  onTap: () => setState(() => _currentIndex = 2),
                ),
                _NavItem(
                  icon: Icons.bar_chart,
                  label: AppStrings.statistics,
                  isSelected: _currentIndex == 3,
                  onTap: () => setState(() => _currentIndex = 3),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DashboardContent extends StatelessWidget {
  const _DashboardContent();

  @override
  Widget build(BuildContext context) {
    // Mock data - would come from providers in real implementation
    final calorieGoal = 1800;
    final caloriesConsumed = 1310;
    final caloriesRemaining = calorieGoal - caloriesConsumed;
    final progress = caloriesConsumed / calorieGoal;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${AppStrings.goodDay}, Max! 👋',
                      style: TextStyle(
                        color: EmeraldTheme.textPrimary,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      AppStrings.todayIsGoodDay,
                      style: TextStyle(
                        color: EmeraldTheme.textSecondary,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        Icons.notifications_outlined,
                        color: EmeraldTheme.textSecondary,
                      ),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: Icon(
                        Icons.person_outline,
                        color: EmeraldTheme.textSecondary,
                      ),
                      onPressed: () {},
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Calorie Circle
            Center(
              child: Container(
                width: 240,
                height: 240,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: EmeraldTheme.surface,
                  boxShadow: [
                    BoxShadow(
                      color: EmeraldTheme.primary.withOpacity(0.1),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Progress Ring
                    SizedBox(
                      width: 200,
                      height: 200,
                      child: CircularProgressIndicator(
                        value: progress,
                        strokeWidth: 12,
                        backgroundColor: EmeraldTheme.surfaceLight,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          progress > 1 ? AppColors.warning : EmeraldTheme.primary,
                        ),
                      ),
                    ),
                    // Center Content
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '$caloriesRemaining',
                          style: TextStyle(
                            color: EmeraldTheme.textPrimary,
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          AppStrings.remaining,
                          style: TextStyle(
                            color: EmeraldTheme.textSecondary,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${AppStrings.of} $calorieGoal ${AppStrings.kcal}',
                          style: TextStyle(
                            color: EmeraldTheme.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Macro Pills
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _MacroPill(
                  label: AppStrings.protein,
                  value: '45g',
                  target: '/120g',
                  color: AppColors.info,
                ),
                const SizedBox(width: 8),
                _MacroPill(
                  label: AppStrings.carbs,
                  value: '89g',
                  target: '/225g',
                  color: AppColors.warning,
                ),
                const SizedBox(width: 8),
                _MacroPill(
                  label: AppStrings.fat,
                  value: '55g',
                  target: '/70g',
                  color: AppColors.success,
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Streak Badge
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('🔥', style: TextStyle(fontSize: 20)),
                    const SizedBox(width: 8),
                    Text(
                      '5 ${AppStrings.dayStreak}! ${AppStrings.keepItUp}',
                      style: TextStyle(
                        color: AppColors.success,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 32),

            // Today's Meals Section
            Text(
              AppStrings.todaysMeals,
              style: TextStyle(
                color: EmeraldTheme.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 16),

            // Meal Cards
            _MealCard(
              icon: Icons.wb_twilight,
              mealType: AppStrings.breakfast,
              foodName: 'Haferbrei mit Beeren',
              calories: 450,
              isLogged: true,
            ),

            const SizedBox(height: 12),

            _MealCard(
              icon: Icons.wb_sunny,
              mealType: AppStrings.lunch,
              foodName: 'Hähnchen-Reis-Bowl',
              calories: 680,
              isLogged: true,
            ),

            const SizedBox(height: 12),

            _MealCard(
              icon: Icons.nights_stay,
              mealType: AppStrings.dinner,
              foodName: AppStrings.notLoggedYet,
              calories: 0,
              isLogged: false,
            ),

            const SizedBox(height: 12),

            _MealCard(
              icon: Icons.cookie,
              mealType: AppStrings.snack,
              foodName: 'Apfel & Mandeln',
              calories: 180,
              isLogged: true,
            ),

            const SizedBox(height: 80), // Space for FAB
          ],
        ),
      ),
    );
  }
}

class _MacroPill extends StatelessWidget {
  final String label;
  final String value;
  final String target;
  final Color color;

  const _MacroPill({
    required this.label,
    required this.value,
    required this.target,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: EmeraldTheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              color: EmeraldTheme.textSecondary,
              fontSize: 10,
            ),
          ),
          const SizedBox(height: 2),
          Row(
            children: [
              Text(
                value,
                style: TextStyle(
                  color: color,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                target,
                style: TextStyle(
                  color: EmeraldTheme.textSecondary,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MealCard extends StatelessWidget {
  final IconData icon;
  final String mealType;
  final String foodName;
  final int calories;
  final bool isLogged;

  const _MealCard({
    required this.icon,
    required this.mealType,
    required this.foodName,
    required this.calories,
    required this.isLogged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: EmeraldTheme.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isLogged
                  ? EmeraldTheme.primary.withOpacity(0.2)
                  : EmeraldTheme.surfaceLight,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: isLogged ? EmeraldTheme.primary : EmeraldTheme.textSecondary,
              size: 20,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  mealType,
                  style: TextStyle(
                    color: EmeraldTheme.textSecondary,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  foodName,
                  style: TextStyle(
                    color: isLogged
                        ? EmeraldTheme.textPrimary
                        : EmeraldTheme.textSecondary,
                    fontSize: 16,
                    fontWeight: isLogged ? FontWeight.w500 : FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
          if (isLogged)
            Text(
              '$calories ${AppStrings.kcal}',
              style: TextStyle(
                color: EmeraldTheme.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            )
          else
            IconButton(
              icon: Icon(
                Icons.add_circle,
                color: EmeraldTheme.primary,
              ),
              onPressed: () {
                // Navigate to add meal
              },
            ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isLarge;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.isLarge = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          isLarge
              ? Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: EmeraldTheme.primary,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: EmeraldTheme.primary.withOpacity(0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(
                    icon,
                    color: Colors.white,
                    size: 28,
                  ),
                )
              : Icon(
                  icon,
                  color: isSelected ? EmeraldTheme.primary : EmeraldTheme.textSecondary,
                  size: 24,
                ),
          if (!isLarge) ...[
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? EmeraldTheme.primary : EmeraldTheme.textSecondary,
                fontSize: 12,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
