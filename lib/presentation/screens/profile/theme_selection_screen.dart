import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_colors.dart';

class ThemeSelectionScreen extends StatefulWidget {
  const ThemeSelectionScreen({super.key});

  @override
  State<ThemeSelectionScreen> createState() => _ThemeSelectionScreenState();
}

class _ThemeSelectionScreenState extends State<ThemeSelectionScreen> {
  AppTheme _selectedTheme = AppTheme.emerald;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: EmeraldTheme.background,
      appBar: AppBar(
        title: Text(AppStrings.selectTheme),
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
              Text(
                AppStrings.chooseYourStyle,
                style: TextStyle(
                  color: EmeraldTheme.textSecondary,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 24),

              // Theme Cards
              _ThemeCard(
                theme: AppTheme.emerald,
                previewColors: [EmeraldTheme.primary, EmeraldTheme.secondary],
                isSelected: _selectedTheme == AppTheme.emerald,
                onTap: () => setState(() => _selectedTheme = AppTheme.emerald),
              ),

              const SizedBox(height: 12),

              _ThemeCard(
                theme: AppTheme.ocean,
                previewColors: [OceanTheme.primary, OceanTheme.secondary],
                isSelected: _selectedTheme == AppTheme.ocean,
                onTap: () => setState(() => _selectedTheme = AppTheme.ocean),
              ),

              const SizedBox(height: 12),

              _ThemeCard(
                theme: AppTheme.sunset,
                previewColors: [SunsetTheme.primary, SunsetTheme.secondary],
                isSelected: _selectedTheme == AppTheme.sunset,
                onTap: () => setState(() => _selectedTheme = AppTheme.sunset),
              ),

              const SizedBox(height: 12),

              _ThemeCard(
                theme: AppTheme.berry,
                previewColors: [BerryTheme.primary, BerryTheme.secondary],
                isSelected: _selectedTheme == AppTheme.berry,
                onTap: () => setState(() => _selectedTheme = AppTheme.berry),
              ),

              const SizedBox(height: 12),

              _ThemeCard(
                theme: AppTheme.mono,
                previewColors: [MonoTheme.primary, MonoTheme.secondary],
                isSelected: _selectedTheme == AppTheme.mono,
                onTap: () => setState(() => _selectedTheme = AppTheme.mono),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ThemeCard extends StatelessWidget {
  final AppTheme theme;
  final List<Color> previewColors;
  final bool isSelected;
  final VoidCallback onTap;

  const _ThemeCard({
    required this.theme,
    required this.previewColors,
    required this.isSelected,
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
            color: isSelected ? previewColors[0] : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            // Preview
            Container(
              width: 80,
              height: 60,
              decoration: BoxDecoration(
                color: EmeraldTheme.background,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Expanded(
                    flex: 2,
                    child: Container(
                      margin: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: previewColors[0],
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.restaurant,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Container(
                      margin: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: previewColors[1].withOpacity(0.5),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 16),

            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        theme.displayName,
                        style: TextStyle(
                          color: EmeraldTheme.textPrimary,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (isSelected) ...[
                        const SizedBox(width: 8),
                        Icon(
                          Icons.check_circle,
                          color: previewColors[0],
                          size: 20,
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    theme.description,
                    style: TextStyle(
                      color: EmeraldTheme.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            // Color dots
            Row(
              children: previewColors.map((color) {
                return Container(
                  width: 12,
                  height: 12,
                  margin: const EdgeInsets.only(left: 4),
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
