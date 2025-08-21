import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';

class SleepTrackerCard extends StatelessWidget {
  final List<Map<String, dynamic>> sleepData;

  const SleepTrackerCard({
    super.key,
    required this.sleepData,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppTheme.lightTheme.colorScheme.shadow,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Sleep Tracker',
                style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                decoration: BoxDecoration(
                  color: AppTheme.lightTheme.colorScheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Avg: ${_calculateAverageSleep()}h',
                  style: AppTheme.lightTheme.textTheme.labelSmall?.copyWith(
                    color: AppTheme.lightTheme.colorScheme.onSecondaryContainer,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          Container(
            width: double.infinity,
            height: 25.h,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: 12,
                barTouchData: BarTouchData(
                  enabled: true,
                  touchTooltipData: BarTouchTooltipData(
                    getTooltipItem: (group, groupIndex, rod, rodIndex) {
                      String day = '';
                      switch (group.x.toInt()) {
                        case 0:
                          day = 'Monday';
                          break;
                        case 1:
                          day = 'Tuesday';
                          break;
                        case 2:
                          day = 'Wednesday';
                          break;
                        case 3:
                          day = 'Thursday';
                          break;
                        case 4:
                          day = 'Friday';
                          break;
                        case 5:
                          day = 'Saturday';
                          break;
                        case 6:
                          day = 'Sunday';
                          break;
                      }
                      return BarTooltipItem(
                        '$day\n${rod.toY.toStringAsFixed(1)}h',
                        AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                              color: AppTheme.lightTheme.colorScheme.onSurface,
                              fontWeight: FontWeight.w500,
                            ) ??
                            const TextStyle(),
                      );
                    },
                  ),
                ),
                titlesData: FlTitlesData(
                  show: true,
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (double value, TitleMeta meta) {
                        const style = TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w400,
                        );
                        Widget text;
                        switch (value.toInt()) {
                          case 0:
                            text = const Text('M', style: style);
                            break;
                          case 1:
                            text = const Text('T', style: style);
                            break;
                          case 2:
                            text = const Text('W', style: style);
                            break;
                          case 3:
                            text = const Text('T', style: style);
                            break;
                          case 4:
                            text = const Text('F', style: style);
                            break;
                          case 5:
                            text = const Text('S', style: style);
                            break;
                          case 6:
                            text = const Text('S', style: style);
                            break;
                          default:
                            text = const Text('', style: style);
                            break;
                        }
                        return SideTitleWidget(
                          axisSide: meta.axisSide,
                          child: text,
                        );
                      },
                      reservedSize: 30,
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 28,
                      interval: 2,
                      getTitlesWidget: (double value, TitleMeta meta) {
                        const style = TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w400,
                        );
                        return Text('${value.toInt()}h', style: style);
                      },
                    ),
                  ),
                ),
                borderData: FlBorderData(
                  show: false,
                ),
                barGroups: (sleepData as List).asMap().entries.map((entry) {
                  int index = entry.key;
                  Map<String, dynamic> data = entry.value;
                  return BarChartGroupData(
                    x: index,
                    barRods: [
                      BarChartRodData(
                        toY: (data["hours"] as double),
                        gradient: LinearGradient(
                          colors: [
                            AppTheme.lightTheme.colorScheme.secondary,
                            AppTheme.lightTheme.colorScheme.primary,
                          ],
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                        ),
                        width: 6.w,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ],
                  );
                }).toList(),
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 2,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                      color: AppTheme.lightTheme.colorScheme.outline
                          .withValues(alpha: 0.2),
                      strokeWidth: 1,
                    );
                  },
                ),
              ),
            ),
          ),
          SizedBox(height: 2.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildSleepMetric(
                  'Quality Score', '${_calculateQualityScore()}/10'),
              _buildSleepMetric('Deep Sleep', '${_calculateDeepSleep()}%'),
              _buildSleepMetric('REM Sleep', '${_calculateREMSleep()}%'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSleepMetric(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppTheme.lightTheme.colorScheme.primary,
          ),
        ),
        SizedBox(height: 0.5.h),
        Text(
          label,
          style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
            color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  String _calculateAverageSleep() {
    if (sleepData.isEmpty) return '0.0';
    double total = (sleepData as List)
        .fold(0.0, (sum, data) => sum + (data["hours"] as double));
    return (total / sleepData.length).toStringAsFixed(1);
  }

  int _calculateQualityScore() {
    if (sleepData.isEmpty) return 0;
    double total = (sleepData as List)
        .fold(0.0, (sum, data) => sum + (data["quality"] as int));
    return (total / sleepData.length).round();
  }

  int _calculateDeepSleep() {
    if (sleepData.isEmpty) return 0;
    double total = (sleepData as List)
        .fold(0.0, (sum, data) => sum + (data["deepSleep"] as int));
    return (total / sleepData.length).round();
  }

  int _calculateREMSleep() {
    if (sleepData.isEmpty) return 0;
    double total = (sleepData as List)
        .fold(0.0, (sum, data) => sum + (data["remSleep"] as int));
    return (total / sleepData.length).round();
  }
}
