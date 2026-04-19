import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/responsive_utils.dart';

/// Desktop-optimiertes Dashboard mit Sidebar-Navigation
class DesktopDashboard extends StatefulWidget {
  const DesktopDashboard({super.key});

  @override
  State<DesktopDashboard> createState() => _DesktopDashboardState();
}

class _DesktopDashboardState extends State<DesktopDashboard> {
  int _selectedIndex = 0;

  final List<_NavItem> _navItems = [
    _NavItem(icon: Icons.dashboard, label: 'Dashboard'),
    _NavItem(icon: Icons.add_circle, label: 'Hinzufügen'),
    _NavItem(icon: Icons.history, label: 'Verlauf'),
    _NavItem(icon: Icons.bar_chart, label: 'Statistiken'),
    _NavItem(icon: Icons.settings, label: 'Einstellungen'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: EmeraldTheme.background,
      body: Row(
        children: [
          // Sidebar
          Container(
            width: 250,
            color: EmeraldTheme.surface,
            child: Column(
              children: [
                // Logo
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Row(
                    children: [
                      Icon(
                        Icons.restaurant_menu,
                        color: EmeraldTheme.primary,
                        size: 32,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        AppStrings.appName,
                        style: TextStyle(
                          color: EmeraldTheme.textPrimary,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                
                const Divider(color: Colors.white12),
                
                // Navigation
                Expanded(
                  child: ListView.builder(
                    itemCount: _navItems.length,
                    itemBuilder: (context, index) {
                      final item = _navItems[index];
                      final isSelected = _selectedIndex == index;
                      
                      return ListTile(
                        leading: Icon(
                          item.icon,
                          color: isSelected 
                              ? EmeraldTheme.primary 
                              : EmeraldTheme.textSecondary,
                        ),
                        title: Text(
                          item.label,
                          style: TextStyle(
                            color: isSelected 
                                ? EmeraldTheme.primary 
                                : EmeraldTheme.textPrimary,
                            fontWeight: isSelected 
                                ? FontWeight.w600 
                                : FontWeight.normal,
                          ),
                        ),
                        selected: isSelected,
                        onTap: () => setState(() => _selectedIndex = index),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        selectedTileColor: EmeraldTheme.primary.withOpacity(0.1),
                      );
                    },
                  ),
                ),
                
                // User Info
                const Divider(color: Colors.white12),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: EmeraldTheme.primary.withOpacity(0.2),
                        child: Icon(
                          Icons.person,
                          color: EmeraldTheme.primary,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Max Mustermann',
                              style: TextStyle(
                                color: EmeraldTheme.textPrimary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              'max@email.de',
                              style: TextStyle(
                                color: EmeraldTheme.textSecondary,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          Icons.logout,
                          color: EmeraldTheme.textSecondary,
                        ),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Main Content
          Expanded(
            child: _buildContent(),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    switch (_selectedIndex) {
      case 0:
        return const _DashboardContent();
      case 1:
        return const _AddMealContent();
      case 2:
        return const _HistoryContent();
      case 3:
        return const _StatisticsContent();
      case 4:
        return const _SettingsContent();
      default:
        return const _DashboardContent();
    }
  }
}

class _DashboardContent extends StatelessWidget {
  const _DashboardContent();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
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
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Hier ist dein heutiger Überblick',
                    style: TextStyle(
                      color: EmeraldTheme.textSecondary,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  _StatBadge(
                    icon: Icons.local_fire_department,
                    value: '12',
                    label: AppStrings.dayStreak,
                    color: AppColors.success,
                  ),
                  const SizedBox(width: 16),
                  _StatBadge(
                    icon: Icons.water_drop,
                    value: '6',
                    label: 'Gläser',
                    color: AppColors.info,
                  ),
                ],
              ),
            ],
          ),
          
          const SizedBox(height: 32),
          
          // Main Grid
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left Column
              Expanded(
                flex: 2,
                child: Column(
                  children: [
                    // Calorie Circle Card
                    _CalorieCard(),
                    const SizedBox(height: 24),
                    // Today's Meals
                    _TodaysMealsCard(),
                  ],
                ),
              ),
              
              const SizedBox(width: 24),
              
              // Right Column
              Expanded(
                child: Column(
                  children: [
                    // BMI Card
                    _BMICard(),
                    const SizedBox(height: 24),
                    // Macros Card
                    _MacrosCard(),
                    const SizedBox(height: 24),
                    // Quick Actions
                    _QuickActionsCard(),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatBadge extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;

  const _StatBadge({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: TextStyle(
                  color: color,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                label,
                style: TextStyle(
                  color: color.withOpacity(0.8),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CalorieCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final calorieGoal = 1800;
    final caloriesConsumed = 1310;
    final caloriesRemaining = calorieGoal - caloriesConsumed;
    final progress = caloriesConsumed / calorieGoal;

    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: EmeraldTheme.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          // Circle
          SizedBox(
            width: 200,
            height: 200,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CircularProgressIndicator(
                  value: progress,
                  strokeWidth: 16,
                  backgroundColor: EmeraldTheme.surfaceLight,
                  valueColor: AlwaysStoppedAnimation<Color>(EmeraldTheme.primary),
                ),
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
          
          const SizedBox(width: 48),
          
          // Stats
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Heute verbraucht',
                  style: TextStyle(
                    color: EmeraldTheme.textSecondary,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '$caloriesConsumed ${AppStrings.kcal}',
                  style: TextStyle(
                    color: EmeraldTheme.textPrimary,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),
                LinearProgressIndicator(
                  value: progress,
                  backgroundColor: EmeraldTheme.surfaceLight,
                  valueColor: AlwaysStoppedAnimation<Color>(EmeraldTheme.primary),
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(4),
                ),
                const SizedBox(height: 8),
                Text(
                  '${(progress * 100).round()}% ${AppStrings.of} Ziel erreicht',
                  style: TextStyle(
                    color: EmeraldTheme.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TodaysMealsCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: EmeraldTheme.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.todaysMeals,
                style: TextStyle(
                  color: EmeraldTheme.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Text('Alle anzeigen'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _MealRow(
            icon: Icons.wb_twilight,
            meal: AppStrings.breakfast,
            food: 'Haferbrei mit Beeren',
            calories: 450,
          ),
          const Divider(color: Colors.white12),
          _MealRow(
            icon: Icons.wb_sunny,
            meal: AppStrings.lunch,
            food: 'Hähnchen-Reis-Bowl',
            calories: 680,
          ),
          const Divider(color: Colors.white12),
          _MealRow(
            icon: Icons.nights_stay,
            meal: AppStrings.dinner,
            food: AppStrings.notLoggedYet,
            calories: 0,
            isEmpty: true,
          ),
        ],
      ),
    );
  }
}

class _MealRow extends StatelessWidget {
  final IconData icon;
  final String meal;
  final String food;
  final int calories;
  final bool isEmpty;

  const _MealRow({
    required this.icon,
    required this.meal,
    required this.food,
    required this.calories,
    this.isEmpty = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isEmpty 
                  ? EmeraldTheme.surfaceLight 
                  : EmeraldTheme.primary.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: isEmpty ? EmeraldTheme.textSecondary : EmeraldTheme.primary,
              size: 20,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  meal,
                  style: TextStyle(
                    color: EmeraldTheme.textSecondary,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  food,
                  style: TextStyle(
                    color: isEmpty 
                        ? EmeraldTheme.textSecondary 
                        : EmeraldTheme.textPrimary,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          if (!isEmpty)
            Text(
              '$calories ${AppStrings.kcal}',
              style: TextStyle(
                color: EmeraldTheme.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            )
          else
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add, size: 16),
              label: const Text('Hinzufügen'),
              style: ElevatedButton.styleFrom(
                backgroundColor: EmeraldTheme.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              ),
            ),
        ],
      ),
    );
  }
}

class _BMICard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: EmeraldTheme.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.bmi,
            style: TextStyle(
              color: EmeraldTheme.textSecondary,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '27.8',
            style: TextStyle(
              color: EmeraldTheme.textPrimary,
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.warning.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              AppStrings.overweight,
              style: TextStyle(
                color: AppColors.warning,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Ziel: 75 kg (-10 kg)',
            style: TextStyle(
              color: EmeraldTheme.textSecondary,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

class _MacrosCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: EmeraldTheme.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Makros',
            style: TextStyle(
              color: EmeraldTheme.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          _MacroBar(
            label: AppStrings.protein,
            current: 45,
            target: 120,
            color: AppColors.info,
          ),
          const SizedBox(height: 12),
          _MacroBar(
            label: AppStrings.carbs,
            current: 89,
            target: 225,
            color: AppColors.warning,
          ),
          const SizedBox(height: 12),
          _MacroBar(
            label: AppStrings.fat,
            current: 55,
            target: 70,
            color: AppColors.success,
          ),
        ],
      ),
    );
  }
}

class _MacroBar extends StatelessWidget {
  final String label;
  final int current;
  final int target;
  final Color color;

  const _MacroBar({
    required this.label,
    required this.current,
    required this.target,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final progress = (current / target).clamp(0.0, 1.0);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: TextStyle(
                color: EmeraldTheme.textSecondary,
                fontSize: 12,
              ),
            ),
            Text(
              '$current/$target g',
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        LinearProgressIndicator(
          value: progress,
          backgroundColor: EmeraldTheme.surfaceLight,
          valueColor: AlwaysStoppedAnimation<Color>(color),
          minHeight: 6,
          borderRadius: BorderRadius.circular(3),
        ),
      ],
    );
  }
}

class _QuickActionsCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: EmeraldTheme.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Schnellaktionen',
            style: TextStyle(
              color: EmeraldTheme.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          _QuickActionButton(
            icon: Icons.add,
            label: 'Mahlzeit hinzufügen',
            onTap: () {},
          ),
          const SizedBox(height: 8),
          _QuickActionButton(
            icon: Icons.water_drop,
            label: 'Wasser trinken',
            onTap: () {},
          ),
          const SizedBox(height: 8),
          _QuickActionButton(
            icon: Icons.fitness_center,
            label: 'Sport eintragen',
            onTap: () {},
          ),
          const SizedBox(height: 8),
          _QuickActionButton(
            icon: Icons.monitor_weight,
            label: 'Gewicht eingeben',
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: EmeraldTheme.surfaceLight,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: EmeraldTheme.primary,
              size: 18,
            ),
            const SizedBox(width: 12),
            Text(
              label,
              style: TextStyle(
                color: EmeraldTheme.textPrimary,
                fontSize: 14,
              ),
            ),
            const Spacer(),
            Icon(
              Icons.arrow_forward_ios,
              color: EmeraldTheme.textSecondary,
              size: 14,
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;

  _NavItem({required this.icon, required this.label});
}

// Placeholder content for other tabs
class _AddMealContent extends StatelessWidget {
  const _AddMealContent();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Mahlzeit hinzufügen',
        style: TextStyle(color: EmeraldTheme.textPrimary),
      ),
    );
  }
}

class _HistoryContent extends StatelessWidget {
  const _HistoryContent();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Verlauf',
        style: TextStyle(color: EmeraldTheme.textPrimary),
      ),
    );
  }
}

class _StatisticsContent extends StatelessWidget {
  const _StatisticsContent();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Statistiken',
        style: TextStyle(color: EmeraldTheme.textPrimary),
      ),
    );
  }
}

class _SettingsContent extends StatelessWidget {
  const _SettingsContent();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Einstellungen',
        style: TextStyle(color: EmeraldTheme.textPrimary),
      ),
    );
  }
}
