import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';

class FaceDiaryCard extends StatelessWidget {
  final List<Map<String, dynamic>> faceDiaryData;

  const FaceDiaryCard({
    super.key,
    required this.faceDiaryData,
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
                'Face Diary Scoring',
                style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                decoration: BoxDecoration(
                  color: AppTheme.lightTheme.colorScheme.tertiaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'AI Analysis',
                  style: AppTheme.lightTheme.textTheme.labelSmall?.copyWith(
                    color: AppTheme.lightTheme.colorScheme.onTertiaryContainer,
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
            child: PieChart(
              PieChartData(
                pieTouchData: PieTouchData(
                  enabled: true,
                  touchCallback: (FlTouchEvent event, pieTouchResponse) {
                    // Handle touch interactions
                  },
                ),
                borderData: FlBorderData(show: false),
                sectionsSpace: 2,
                centerSpaceRadius: 8.w,
                sections: _buildPieChartSections(),
              ),
            ),
          ),
          SizedBox(height: 2.h),
          _buildEmotionLegend(),
          SizedBox(height: 2.h),
          _buildAnalysisInsights(),
        ],
      ),
    );
  }

  List<PieChartSectionData> _buildPieChartSections() {
    final Map<String, int> emotionCounts = {};
    final Map<String, Color> emotionColors = {
      'happy': AppTheme.lightTheme.colorScheme.secondary,
      'sad': AppTheme.lightTheme.colorScheme.error,
      'neutral': AppTheme.lightTheme.colorScheme.outline,
      'excited': AppTheme.lightTheme.colorScheme.primary,
      'anxious': AppTheme.lightTheme.colorScheme.tertiary,
    };

    // Count emotions
    for (var data in faceDiaryData) {
      String emotion = data["dominantEmotion"] as String;
      emotionCounts[emotion] = (emotionCounts[emotion] ?? 0) + 1;
    }

    final total = emotionCounts.values.fold(0, (sum, count) => sum + count);

    return emotionCounts.entries.map((entry) {
      final percentage = (entry.value / total * 100);
      return PieChartSectionData(
        color:
            emotionColors[entry.key] ?? AppTheme.lightTheme.colorScheme.outline,
        value: percentage,
        title: '${percentage.toStringAsFixed(1)}%',
        radius: 12.w,
        titleStyle: AppTheme.lightTheme.textTheme.labelSmall?.copyWith(
          color: AppTheme.lightTheme.colorScheme.onSurface,
          fontWeight: FontWeight.w600,
        ),
      );
    }).toList();
  }

  Widget _buildEmotionLegend() {
    final Map<String, Color> emotionColors = {
      'happy': AppTheme.lightTheme.colorScheme.secondary,
      'sad': AppTheme.lightTheme.colorScheme.error,
      'neutral': AppTheme.lightTheme.colorScheme.outline,
      'excited': AppTheme.lightTheme.colorScheme.primary,
      'anxious': AppTheme.lightTheme.colorScheme.tertiary,
    };

    return Wrap(
      spacing: 3.w,
      runSpacing: 1.h,
      children: emotionColors.entries.map((entry) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 3.w,
              height: 3.w,
              decoration: BoxDecoration(
                color: entry.value,
                shape: BoxShape.circle,
              ),
            ),
            SizedBox(width: 1.w),
            Text(
              entry.key.toUpperCase(),
              style: AppTheme.lightTheme.textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        );
      }).toList(),
    );
  }

  Widget _buildAnalysisInsights() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Pattern Recognition Insights',
            style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 1.h),
          ..._getInsightBulletPoints()
              .map((insight) => Padding(
                    padding: EdgeInsets.only(bottom: 0.5.h),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 1.w,
                          height: 1.w,
                          margin: EdgeInsets.only(top: 1.5.h, right: 2.w),
                          decoration: BoxDecoration(
                            color: AppTheme.lightTheme.colorScheme.primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            insight,
                            style: AppTheme.lightTheme.textTheme.bodySmall
                                ?.copyWith(
                              color: AppTheme
                                  .lightTheme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ))
              .toList(),
        ],
      ),
    );
  }

  List<String> _getInsightBulletPoints() {
    if (faceDiaryData.isEmpty) {
      return ['No face diary data available for analysis'];
    }

    return [
      'Emotional patterns show ${_getMostFrequentEmotion()} as dominant expression',
      'Facial expression consistency improved by ${_getConsistencyScore()}% this week',
      'Micro-expressions indicate ${_getStressLevel()} stress levels during recordings',
      'Eye contact patterns suggest ${_getEngagementLevel()} engagement with therapy',
    ];
  }

  String _getMostFrequentEmotion() {
    final Map<String, int> emotionCounts = {};
    for (var data in faceDiaryData) {
      String emotion = data["dominantEmotion"] as String;
      emotionCounts[emotion] = (emotionCounts[emotion] ?? 0) + 1;
    }

    if (emotionCounts.isEmpty) return 'neutral';

    return emotionCounts.entries
        .reduce((a, b) => a.value > b.value ? a : b)
        .key;
  }

  int _getConsistencyScore() {
    if (faceDiaryData.isEmpty) return 0;
    double total = (faceDiaryData as List)
        .fold(0.0, (sum, data) => sum + (data["consistencyScore"] as int));
    return (total / faceDiaryData.length).round();
  }

  String _getStressLevel() {
    if (faceDiaryData.isEmpty) return 'moderate';
    double avgStress = (faceDiaryData as List)
            .fold(0.0, (sum, data) => sum + (data["stressLevel"] as double)) /
        faceDiaryData.length;

    if (avgStress < 3.0) return 'low';
    if (avgStress < 7.0) return 'moderate';
    return 'high';
  }

  String _getEngagementLevel() {
    if (faceDiaryData.isEmpty) return 'moderate';
    double avgEngagement = (faceDiaryData as List).fold(
            0.0, (sum, data) => sum + (data["engagementScore"] as double)) /
        faceDiaryData.length;

    if (avgEngagement < 4.0) return 'low';
    if (avgEngagement < 7.0) return 'moderate';
    return 'high';
  }
}
