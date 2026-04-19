import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_colors.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
  int _selectedPeriod = 1; // 0=Day, 1=Week, 2=Month, 3=Year

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: EmeraldTheme.background,
      appBar: AppBar(
        title: Text(AppStrings.statistics),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.upload),
            onPressed: () {
              // TODO: Export
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Period Selector
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: EmeraldTheme.surface,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    _PeriodButton(
                      label: AppStrings.day,
                      isSelected: _selectedPeriod == 0,
                      onTap: () => setState(() => _selectedPeriod = 0),
                    ),
                    _PeriodButton(
                      label: AppStrings.week,
                      isSelected: _selectedPeriod == 1,
                      onTap: () => setState(() => _selectedPeriod = 1),
                    ),
                    _PeriodButton(
                      label: AppStrings.month,
                      isSelected: _selectedPeriod == 2,
                      onTap: () => setState(() => _selectedPeriod = 2),
                    ),
                    _PeriodButton(
                      label: AppStrings.year,
                      isSelected: _selectedPeriod == 3,
                      onTap: () => setState(() => _selectedPeriod = 3),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Calorie Chart
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: EmeraldTheme.surface,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Kalorienverlauf',
                      style: TextStyle(
                        color: EmeraldTheme.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 200,
                      child: LineChart(
                        _buildCalorieChart(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _DayLabel('Mo'),
                        _DayLabel('Di'),
                        _DayLabel('Mi'),
                        _DayLabel('Do'),
                        _DayLabel('Fr'),
                        _DayLabel('Sa'),
                        _DayLabel('So'),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Average & Trend
              Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      label: AppStrings.average,
                      value: '1,650',
                      unit: '${AppStrings.kcal}/${AppStrings.day}',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _StatCard(
                      label: AppStrings.trend,
                      value: '-300',
                      unit: AppStrings.vsLastWeek,
                      isPositive: true,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Macro Distribution
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: EmeraldTheme.surface,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.macroDistribution,
                      style: TextStyle(
                        color: EmeraldTheme.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        SizedBox(
                          height: 150,
                          width: 150,
                          child: PieChart(
                            _buildMacroChart(),
                          ),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _MacroLegend(
                                color: AppColors.info,
                                label: AppStrings.protein,
                                value: '30%',
                              ),
                              const SizedBox(height: 12),
                              _MacroLegend(
                                color: AppColors.warning,
                                label: AppStrings.carbs,
                                value: '40%',
                              ),
                              const SizedBox(height: 12),
                              _MacroLegend(
                                color: AppColors.success,
                                label: AppStrings.fat,
                                value: '30%',
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Macro Averages
              Text(
                'Makro-Ø (7 ${AppStrings.day})',
                style: TextStyle(
                  color: EmeraldTheme.textSecondary,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 12),
              _MacroProgress(
                label: AppStrings.protein,
                current: 95,
                target: 140,
                color: AppColors.info,
              ),
              const SizedBox(height: 8),
              _MacroProgress(
                label: AppStrings.carbs,
                current: 180,
                target: 225,
                color: AppColors.warning,
              ),
              const SizedBox(height: 8),
              _MacroProgress(
                label: AppStrings.fat,
                current: 55,
                target: 70,
                color: AppColors.success,
              ),

              const SizedBox(height: 24),

              // Weight Progress
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: EmeraldTheme.surface,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.weightProgress,
                      style: TextStyle(
                        color: EmeraldTheme.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 150,
                      child: LineChart(
                        _buildWeightChart(),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Weight Summary
              Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      label: AppStrings.current,
                      value: '82.5',
                      unit: 'kg (-2.5 kg) 🎉',
                      isPositive: true,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _StatCard(
                      label: AppStrings.goal,
                      value: '75',
                      unit: '${AppStrings.left} 7.5 kg',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Export Button
              ElevatedButton.icon(
                onPressed: () {
                  // TODO: Export to Excel
                },
                icon: const Icon(Icons.file_download),
                label: Text(AppStrings.exportToExcel),
                style: ElevatedButton.styleFrom(
                  backgroundColor: EmeraldTheme.surface,
                  foregroundColor: EmeraldTheme.textPrimary,
                  minimumSize: const Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(color: EmeraldTheme.primary),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  LineChartData _buildCalorieChart() {
    return LineChartData(
      gridData: FlGridData(show: false),
      titlesData: FlTitlesData(show: false),
      borderData: FlBorderData(show: false),
      minX: 0,
      maxX: 6,
      minY: 1000,
      maxY: 2000,
      lineBarsData: [
        LineChartBarData(
          spots: const [
            FlSpot(0, 1650),
            FlSpot(1, 1800),
            FlSpot(2, 1550),
            FlSpot(3, 1700),
            FlSpot(4, 1600),
            FlSpot(5, 1750),
            FlSpot(6, 1310),
          ],
          isCurved: true,
          color: EmeraldTheme.primary,
          barWidth: 3,
          dotData: FlDotData(show: true),
          belowBarData: BarAreaData(
            show: true,
            color: EmeraldTheme.primary.withOpacity(0.1),
          ),
        ),
      ],
    );
  }

  PieChartData _buildMacroChart() {
    return PieChartData(
      sectionsSpace: 2,
      centerSpaceRadius: 30,
      sections: [
        PieChartSectionData(
          value: 30,
          color: AppColors.info,
          radius: 50,
          title: '',
        ),
        PieChartSectionData(
          value: 40,
          color: AppColors.warning,
          radius: 50,
          title: '',
        ),
        PieChartSectionData(
          value: 30,
          color: AppColors.success,
          radius: 50,
          title: '',
        ),
      ],
    );
  }

  LineChartData _buildWeightChart() {
    return LineChartData(
      gridData: FlGridData(show: false),
      titlesData: FlTitlesData(show: false),
      borderData: FlBorderData(show: false),
      minX: 0,
      maxX: 4,
      minY: 80,
      maxY: 86,
      lineBarsData: [
        LineChartBarData(
          spots: const [
            FlSpot(0, 85),
            FlSpot(1, 84.2),
            FlSpot(2, 83.5),
            FlSpot(3, 82.8),
            FlSpot(4, 82.5),
          ],
          isCurved: true,
          color: AppColors.success,
          barWidth: 3,
          dotData: FlDotData(show: false),
          belowBarData: BarAreaData(
            show: true,
            color: AppColors.success.withOpacity(0.1),
          ),
        ),
      ],
    );
  }
}

class _PeriodButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _PeriodButton({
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
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? EmeraldTheme.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected ? Colors.white : EmeraldTheme.textSecondary,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }
}

class _DayLabel extends StatelessWidget {
  final String label;

  const _DayLabel(this.label);

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: TextStyle(
        color: EmeraldTheme.textSecondary,
        fontSize: 12,
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final String unit;
  final bool isPositive;

  const _StatCard({
    required this.label,
    required this.value,
    required this.unit,
    this.isPositive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: EmeraldTheme.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: EmeraldTheme.textSecondary,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              color: EmeraldTheme.textPrimary,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            unit,
            style: TextStyle(
              color: isPositive ? AppColors.success : EmeraldTheme.textSecondary,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class _MacroLegend extends StatelessWidget {
  final Color color;
  final String label;
  final String value;

  const _MacroLegend({
    required this.color,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              color: EmeraldTheme.textSecondary,
              fontSize: 14,
            ),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: EmeraldTheme.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _MacroProgress extends StatelessWidget {
  final String label;
  final int current;
  final int target;
  final Color color;

  const _MacroProgress({
    required this.label,
    required this.current,
    required this.target,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final progress = current / target;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: EmeraldTheme.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '• $label',
                style: TextStyle(
                  color: EmeraldTheme.textPrimary,
                ),
              ),
              Text(
                '$current/$target g (${(progress * 100).round()}%)',
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: progress.clamp(0.0, 1.0),
            backgroundColor: EmeraldTheme.surfaceLight,
            valueColor: AlwaysStoppedAnimation<Color>(color),
            minHeight: 6,
            borderRadius: BorderRadius.circular(3),
          ),
        ],
      ),
    );
  }
}
