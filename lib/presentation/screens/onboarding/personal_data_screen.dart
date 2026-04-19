import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_colors.dart';
import 'goals_screen.dart';

class PersonalDataScreen extends StatefulWidget {
  const PersonalDataScreen({super.key});

  @override
  State<PersonalDataScreen> createState() => _PersonalDataScreenState();
}

class _PersonalDataScreenState extends State<PersonalDataScreen> {
  final _nameController = TextEditingController();
  String? _selectedGender;
  int _age = 35;
  int _height = 175;
  int _weight = 85;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                AppStrings.personalDataTitle,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: EmeraldTheme.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              
              const SizedBox(height: 8),
              
              // Subtitle
              Text(
                AppStrings.personalDataSubtitle,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: EmeraldTheme.textSecondary,
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Progress indicator
              LinearProgressIndicator(
                value: 0.33,
                backgroundColor: EmeraldTheme.surfaceLight,
                valueColor: AlwaysStoppedAnimation<Color>(EmeraldTheme.primary),
              ),
              
              const SizedBox(height: 32),
              
              // Name Input
              Text(
                AppStrings.yourName,
                style: TextStyle(
                  color: EmeraldTheme.textSecondary,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _nameController,
                style: TextStyle(color: EmeraldTheme.textPrimary),
                decoration: InputDecoration(
                  hintText: 'Max Mustermann',
                  hintStyle: TextStyle(color: EmeraldTheme.textSecondary.withOpacity(0.5)),
                  filled: true,
                  fillColor: EmeraldTheme.surface,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Gender Selection
              Text(
                AppStrings.gender,
                style: TextStyle(
                  color: EmeraldTheme.textSecondary,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: _GenderButton(
                      icon: Icons.male,
                      label: AppStrings.male,
                      isSelected: _selectedGender == 'male',
                      onTap: () => setState(() => _selectedGender = 'male'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _GenderButton(
                      icon: Icons.female,
                      label: AppStrings.female,
                      isSelected: _selectedGender == 'female',
                      onTap: () => setState(() => _selectedGender = 'female'),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 24),
              
              // Age
              _buildNumberSelector(
                label: AppStrings.age,
                value: _age,
                unit: AppStrings.years,
                min: 10,
                max: 100,
                onChanged: (value) => setState(() => _age = value),
              ),
              
              const SizedBox(height: 24),
              
              // Height
              _buildSliderSelector(
                label: AppStrings.height,
                value: _height,
                unit: AppStrings.cm,
                min: 140,
                max: 220,
                onChanged: (value) => setState(() => _height = value.round()),
              ),
              
              const SizedBox(height: 24),
              
              // Weight
              _buildSliderSelector(
                label: AppStrings.weight,
                value: _weight,
                unit: AppStrings.kg,
                min: 40,
                max: 200,
                onChanged: (value) => setState(() => _weight = value.round()),
              ),
              
              const SizedBox(height: 32),
              
              // Continue Button
              ElevatedButton(
                onPressed: _canContinue() ? _onContinue : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: EmeraldTheme.primary,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: EmeraldTheme.surfaceLight,
                  minimumSize: const Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      AppStrings.continueButton,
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

  bool _canContinue() {
    return _nameController.text.isNotEmpty && _selectedGender != null;
  }

  void _onContinue() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => GoalsScreen(
          name: _nameController.text,
          gender: _selectedGender!,
          age: _age,
          height: _height,
          weight: _weight,
        ),
      ),
    );
  }

  Widget _buildNumberSelector({
    required String label,
    required int value,
    required String unit,
    required int min,
    required int max,
    required ValueChanged<int> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: EmeraldTheme.textSecondary,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: EmeraldTheme.surface,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: Icon(Icons.remove_circle_outline, color: EmeraldTheme.primary),
                onPressed: value > min ? () => onChanged(value - 1) : null,
              ),
              Text(
                '$value $unit',
                style: TextStyle(
                  color: EmeraldTheme.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              IconButton(
                icon: Icon(Icons.add_circle_outline, color: EmeraldTheme.primary),
                onPressed: value < max ? () => onChanged(value + 1) : null,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSliderSelector({
    required String label,
    required int value,
    required String unit,
    required double min,
    required double max,
    required ValueChanged<double> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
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
                '$value $unit',
                style: TextStyle(
                  color: EmeraldTheme.textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Slider(
                value: value.toDouble(),
                min: min,
                max: max,
                activeColor: EmeraldTheme.primary,
                inactiveColor: EmeraldTheme.surfaceLight,
                onChanged: onChanged,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _GenderButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _GenderButton({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: isSelected ? EmeraldTheme.primary : EmeraldTheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: isSelected
              ? Border.all(color: EmeraldTheme.primary, width: 2)
              : null,
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 32,
              color: isSelected ? Colors.white : EmeraldTheme.textSecondary,
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : EmeraldTheme.textSecondary,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
