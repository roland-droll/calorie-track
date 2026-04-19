import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_colors.dart';

class AddMealScreen extends StatelessWidget {
  const AddMealScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: EmeraldTheme.background,
      appBar: AppBar(
        title: Text(AppStrings.addMeal),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Meal Type Selection
              Text(
                AppStrings.whenDidYouEat,
                style: TextStyle(
                  color: EmeraldTheme.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  _MealTypeButton(
                    icon: Icons.wb_twilight,
                    label: AppStrings.breakfast,
                    isSelected: true,
                    onTap: () {},
                  ),
                  const SizedBox(width: 8),
                  _MealTypeButton(
                    icon: Icons.wb_sunny,
                    label: AppStrings.lunch,
                    isSelected: false,
                    onTap: () {},
                  ),
                  const SizedBox(width: 8),
                  _MealTypeButton(
                    icon: Icons.nights_stay,
                    label: AppStrings.dinner,
                    isSelected: false,
                    onTap: () {},
                  ),
                  const SizedBox(width: 8),
                  _MealTypeButton(
                    icon: Icons.cookie,
                    label: AppStrings.snack,
                    isSelected: false,
                    onTap: () {},
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // Capture Methods
              Text(
                AppStrings.captureMethod,
                style: TextStyle(
                  color: EmeraldTheme.textSecondary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 16),

              _CaptureMethodCard(
                icon: Icons.camera_alt,
                title: AppStrings.takePhoto,
                subtitle: AppStrings.aiRecognizes,
                onTap: () {
                  // TODO: Open camera
                },
              ),

              const SizedBox(height: 12),

              _CaptureMethodCard(
                icon: Icons.mic,
                title: AppStrings.voiceInput,
                subtitle: AppStrings.voiceExample,
                onTap: () {
                  // TODO: Open voice input
                },
              ),

              const SizedBox(height: 12),

              _CaptureMethodCard(
                icon: Icons.edit,
                title: AppStrings.manualEntry,
                subtitle: AppStrings.searchFood,
                onTap: () {
                  // TODO: Open manual entry
                },
              ),

              const SizedBox(height: 32),

              // Recently Used
              Text(
                AppStrings.recentlyUsed,
                style: TextStyle(
                  color: EmeraldTheme.textSecondary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 16),

              _RecentItem(
                name: 'Croissant',
                calories: 280,
                portion: '1 ${AppStrings.piece}',
              ),

              const SizedBox(height: 8),

              _RecentItem(
                name: 'Cappuccino',
                calories: 120,
                portion: '1 ${AppStrings.cup}',
              ),

              const SizedBox(height: 8),

              _RecentItem(
                name: 'Caesar Salad',
                calories: 450,
                portion: '1 ${AppStrings.portion}',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MealTypeButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _MealTypeButton({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? EmeraldTheme.primary : EmeraldTheme.surface,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Icon(
                icon,
                color: isSelected ? Colors.white : EmeraldTheme.textSecondary,
                size: 24,
              ),
              const SizedBox(height: 4),
              Text(
                label.substring(0, 2).toUpperCase(),
                style: TextStyle(
                  color: isSelected ? Colors.white : EmeraldTheme.textSecondary,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CaptureMethodCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _CaptureMethodCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: EmeraldTheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: EmeraldTheme.primary.withOpacity(0.2),
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: EmeraldTheme.primary.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: EmeraldTheme.primary,
                size: 28,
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
                    subtitle,
                    style: TextStyle(
                      color: EmeraldTheme.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: EmeraldTheme.textSecondary,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}

class _RecentItem extends StatelessWidget {
  final String name;
  final int calories;
  final String portion;

  const _RecentItem({
    required this.name,
    required this.calories,
    required this.portion,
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
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: EmeraldTheme.surfaceLight,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.restaurant,
              color: EmeraldTheme.textSecondary,
              size: 20,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    color: EmeraldTheme.textPrimary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  portion,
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
    );
  }
}
