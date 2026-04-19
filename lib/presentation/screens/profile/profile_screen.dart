import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_colors.dart';
import 'theme_selection_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: EmeraldTheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const SizedBox(height: 24),

              // Avatar
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: EmeraldTheme.primary.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.person,
                  size: 40,
                  color: EmeraldTheme.primary,
                ),
              ),

              const SizedBox(height: 16),

              // Name
              Text(
                'Max Mustermann',
                style: TextStyle(
                  color: EmeraldTheme.textPrimary,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 4),

              // Email
              Text(
                'max@email.de',
                style: TextStyle(
                  color: EmeraldTheme.textSecondary,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 24),

              // Streak Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: EmeraldTheme.surface,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.success.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        '🔥',
                        style: TextStyle(fontSize: 24),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppStrings.currentStreak,
                            style: TextStyle(
                              color: EmeraldTheme.textSecondary,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '12 ${AppStrings.dayStreak}',
                            style: TextStyle(
                              color: EmeraldTheme.textPrimary,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${AppStrings.record}: 28 ${AppStrings.dayStreak}',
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
              ),

              const SizedBox(height: 32),

              // Settings Section
              _SectionHeader(AppStrings.settings),

              const SizedBox(height: 12),

              _SettingsTile(
                icon: Icons.palette,
                title: AppStrings.theme,
                subtitle: 'Emerald (Standard)',
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const ThemeSelectionScreen(),
                    ),
                  );
                },
              ),

              _SettingsTile(
                icon: Icons.notifications,
                title: AppStrings.reminders,
                subtitle: '${AppStrings.active} (3)',
                onTap: () {},
              ),

              _SettingsTile(
                icon: Icons.person,
                title: AppStrings.personalData,
                onTap: () {},
              ),

              _SettingsTile(
                icon: Icons.flag,
                title: AppStrings.changeGoals,
                subtitle: '${AppStrings.loseWeight}: 75 kg',
                onTap: () {},
              ),

              _SettingsTile(
                icon: Icons.backup,
                title: AppStrings.backupRestore,
                onTap: () {},
              ),

              _SettingsTile(
                icon: Icons.upload,
                title: AppStrings.exportData,
                onTap: () {},
              ),

              const SizedBox(height: 32),

              // App Section
              _SectionHeader(AppStrings.app),

              const SizedBox(height: 12),

              _SettingsTile(
                icon: Icons.info,
                title: AppStrings.about,
                onTap: () {},
              ),

              _SettingsTile(
                icon: Icons.privacy_tip,
                title: AppStrings.privacy,
                onTap: () {},
              ),

              const SizedBox(height: 32),

              // Version
              Text(
                'CalorieTrack v1.0.0',
                style: TextStyle(
                  color: EmeraldTheme.textSecondary,
                  fontSize: 12,
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader(this.title);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: TextStyle(
          color: EmeraldTheme.textSecondary,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 1,
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  const _SettingsTile({
    required this.icon,
    required this.title,
    this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        margin: const EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
          color: EmeraldTheme.surface,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: EmeraldTheme.surfaceLight,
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
                    title,
                    style: TextStyle(
                      color: EmeraldTheme.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      subtitle!,
                      style: TextStyle(
                        color: EmeraldTheme.textSecondary,
                        fontSize: 14,
                      ),
                    ),
                  ],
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
