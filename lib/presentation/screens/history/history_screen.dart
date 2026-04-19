import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_colors.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: EmeraldTheme.background,
      appBar: AppBar(
        title: Text(AppStrings.history),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Filters
            Row(
              children: [
                _FilterChip(
                  label: AppStrings.today,
                  isSelected: true,
                  onTap: () {},
                ),
                const SizedBox(width: 8),
                _FilterChip(
                  label: AppStrings.week,
                  isSelected: false,
                  onTap: () {},
                ),
                const SizedBox(width: 8),
                _FilterChip(
                  label: AppStrings.allMeals,
                  isSelected: false,
                  onTap: () {},
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Date Header
            _DateHeader(date: '19. APRIL 2026'),

            const SizedBox(height: 16),

            // Meal Entries
            _HistoryItem(
              icon: Icons.wb_twilight,
              time: '08:30',
              name: 'Haferbrei mit Beeren',
              calories: 450,
              macros: 'P:18 C:65 F:12',
            ),

            const SizedBox(height: 8),

            _HistoryItem(
              icon: Icons.wb_sunny,
              time: '12:45',
              name: 'Hähnchen-Reis-Bowl',
              calories: 680,
              macros: 'P:45 C:78 F:22',
            ),

            const SizedBox(height: 8),

            _HistoryItem(
              icon: Icons.cookie,
              time: '15:30',
              name: 'Apfel & Mandeln',
              calories: 180,
              macros: 'P:4 C:22 F:10',
            ),

            const SizedBox(height: 24),

            // Daily Summary
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: EmeraldTheme.surface,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppStrings.dailySummary,
                    style: TextStyle(
                      color: EmeraldTheme.textSecondary,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        '1,310 / 1,800 ${AppStrings.kcal}',
                        style: TextStyle(
                          color: EmeraldTheme.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        Icons.check_circle,
                        color: AppColors.success,
                        size: 20,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Previous Day
            _DateHeader(date: '18. APRIL 2026'),

            const SizedBox(height: 16),

            _HistoryItem(
              icon: Icons.wb_twilight,
              time: '08:15',
              name: 'Rührei mit Toast',
              calories: 380,
              macros: 'P:22 C:35 F:18',
            ),

            const SizedBox(height: 8),

            _HistoryItem(
              icon: Icons.wb_sunny,
              time: '13:00',
              name: 'Pasta Carbonara',
              calories: 720,
              macros: 'P:28 C:85 F:32',
            ),

            const SizedBox(height: 8),

            _HistoryItem(
              icon: Icons.nights_stay,
              time: '19:00',
              name: 'Lachs mit Gemüse',
              calories: 520,
              macros: 'P:38 C:25 F:28',
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? EmeraldTheme.primary : EmeraldTheme.surface,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : EmeraldTheme.textSecondary,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}

class _DateHeader extends StatelessWidget {
  final String date;

  const _DateHeader({required this.date});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Divider(color: EmeraldTheme.surfaceLight)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            date,
            style: TextStyle(
              color: EmeraldTheme.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              letterSpacing: 1,
            ),
          ),
        ),
        Expanded(child: Divider(color: EmeraldTheme.surfaceLight)),
      ],
    );
  }
}

class _HistoryItem extends StatelessWidget {
  final IconData icon;
  final String time;
  final String name;
  final int calories;
  final String macros;

  const _HistoryItem({
    required this.icon,
    required this.time,
    required this.name,
    required this.calories,
    required this.macros,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(name + time),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          color: AppColors.error,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: Container(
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
                color: EmeraldTheme.primary.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                color: EmeraldTheme.primary,
                size: 20,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    time,
                    style: TextStyle(
                      color: EmeraldTheme.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    name,
                    style: TextStyle(
                      color: EmeraldTheme.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    macros,
                    style: TextStyle(
                      color: EmeraldTheme.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              '$calories ${AppStrings.kcal}',
              style: TextStyle(
                color: EmeraldTheme.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
