import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class PatientDetailViewWidget extends StatefulWidget {
  final Map<String, dynamic> patient;

  const PatientDetailViewWidget({
    Key? key,
    required this.patient,
  }) : super(key: key);

  @override
  State<PatientDetailViewWidget> createState() =>
      _PatientDetailViewWidgetState();
}

class _PatientDetailViewWidgetState extends State<PatientDetailViewWidget>
    with TickerProviderStateMixin {
  late TabController _tabController;
  String _selectedTimeRange = 'Week';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      child: Column(
        children: [
          _buildPatientHeader(),
          _buildTimeRangeSelector(),
          _buildTabBar(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildMoodTrackingTab(),
                _buildSleepAnalysisTab(),
                _buildVideoAnalysisTab(),
                _buildTaskProgressTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPatientHeader() {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        border: Border(
          bottom: BorderSide(
            color:
                AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 8.w,
            backgroundColor:
                AppTheme.lightTheme.colorScheme.primary.withValues(alpha: 0.1),
            child: CustomIconWidget(
              iconName: 'person',
              color: AppTheme.lightTheme.colorScheme.primary,
              size: 8.w,
            ),
          ),
          SizedBox(width: 4.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.patient['name'] ?? 'Unknown Patient',
                  style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 0.5.h),
                Text(
                  'Patient ID: ${widget.patient['id'] ?? 'N/A'}',
                  style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                    color: AppTheme.lightTheme.colorScheme.onSurface
                        .withValues(alpha: 0.6),
                  ),
                ),
                SizedBox(height: 0.5.h),
                Text(
                  'Last Activity: ${widget.patient['lastActivity'] ?? 'No recent activity'}',
                  style: AppTheme.lightTheme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
          ElevatedButton.icon(
            onPressed: _exportPatientReport,
            icon: CustomIconWidget(
              iconName: 'download',
              color: Colors.white,
              size: 4.w,
            ),
            label: Text('Export'),
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.5.h),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeRangeSelector() {
    final timeRanges = ['Day', 'Week', 'Month', '3 Months'];

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      child: Row(
        children: [
          Text(
            'Time Range:',
            style: AppTheme.lightTheme.textTheme.titleSmall,
          ),
          SizedBox(width: 4.w),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: timeRanges.map((range) {
                  final isSelected = _selectedTimeRange == range;
                  return Padding(
                    padding: EdgeInsets.only(right: 2.w),
                    child: FilterChip(
                      label: Text(range),
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() {
                          _selectedTimeRange = range;
                        });
                      },
                      backgroundColor: AppTheme.lightTheme.colorScheme.surface,
                      selectedColor: AppTheme.lightTheme.colorScheme.primary
                          .withValues(alpha: 0.2),
                      checkmarkColor: AppTheme.lightTheme.colorScheme.primary,
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color:
                AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
      ),
      child: TabBar(
        controller: _tabController,
        isScrollable: true,
        tabs: [
          Tab(text: 'Mood Tracking'),
          Tab(text: 'Sleep Analysis'),
          Tab(text: 'Video Analysis'),
          Tab(text: 'Task Progress'),
        ],
      ),
    );
  }

  Widget _buildMoodTrackingTab() {
    final List<Map<String, dynamic>> moodData = [
      {"day": "Mon", "mood": 3, "date": "2025-07-23"},
      {"day": "Tue", "mood": 2, "date": "2025-07-24"},
      {"day": "Wed", "mood": 4, "date": "2025-07-25"},
      {"day": "Thu", "mood": 3, "date": "2025-07-26"},
      {"day": "Fri", "mood": 2, "date": "2025-07-27"},
      {"day": "Sat", "mood": 3, "date": "2025-07-28"},
      {"day": "Sun", "mood": 4, "date": "2025-07-29"},
    ];

    return SingleChildScrollView(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Mood Trends',
            style: AppTheme.lightTheme.textTheme.titleLarge,
          ),
          SizedBox(height: 2.h),
          Container(
            height: 40.h,
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.colorScheme.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppTheme.lightTheme.colorScheme.outline
                    .withValues(alpha: 0.2),
              ),
            ),
            child: LineChart(
              LineChartData(
                gridData: FlGridData(show: true),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        switch (value.toInt()) {
                          case 1:
                            return Text('Sad',
                                style: AppTheme.lightTheme.textTheme.bodySmall);
                          case 2:
                            return Text('Normal',
                                style: AppTheme.lightTheme.textTheme.bodySmall);
                          case 3:
                            return Text('Happy',
                                style: AppTheme.lightTheme.textTheme.bodySmall);
                          case 4:
                            return Text('Excited',
                                style: AppTheme.lightTheme.textTheme.bodySmall);
                          default:
                            return Text('');
                        }
                      },
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        final index = value.toInt();
                        if (index >= 0 && index < moodData.length) {
                          return Text(
                            moodData[index]['day'],
                            style: AppTheme.lightTheme.textTheme.bodySmall,
                          );
                        }
                        return Text('');
                      },
                    ),
                  ),
                  topTitles:
                      AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles:
                      AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                borderData: FlBorderData(show: true),
                minX: 0,
                maxX: (moodData.length - 1).toDouble(),
                minY: 1,
                maxY: 4,
                lineBarsData: [
                  LineChartBarData(
                    spots: moodData.asMap().entries.map((entry) {
                      return FlSpot(entry.key.toDouble(),
                          (entry.value['mood'] as int).toDouble());
                    }).toList(),
                    isCurved: true,
                    color: AppTheme.lightTheme.colorScheme.primary,
                    barWidth: 3,
                    dotData: FlDotData(show: true),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 3.h),
          _buildMoodSummaryCards(),
        ],
      ),
    );
  }

  Widget _buildMoodSummaryCards() {
    return Row(
      children: [
        Expanded(
          child: Card(
            child: Padding(
              padding: EdgeInsets.all(4.w),
              child: Column(
                children: [
                  CustomIconWidget(
                    iconName: 'trending_up',
                    color: AppTheme.successLight,
                    size: 6.w,
                  ),
                  SizedBox(height: 1.h),
                  Text(
                    'Average Mood',
                    style: AppTheme.lightTheme.textTheme.bodySmall,
                  ),
                  Text(
                    '3.0/4.0',
                    style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(width: 2.w),
        Expanded(
          child: Card(
            child: Padding(
              padding: EdgeInsets.all(4.w),
              child: Column(
                children: [
                  CustomIconWidget(
                    iconName: 'calendar_today',
                    color: AppTheme.lightTheme.colorScheme.primary,
                    size: 6.w,
                  ),
                  SizedBox(height: 1.h),
                  Text(
                    'Entries This Week',
                    style: AppTheme.lightTheme.textTheme.bodySmall,
                  ),
                  Text(
                    '28/28',
                    style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSleepAnalysisTab() {
    final List<Map<String, dynamic>> sleepData = [
      {"day": "Mon", "hours": 7.5, "quality": 85},
      {"day": "Tue", "hours": 6.2, "quality": 72},
      {"day": "Wed", "hours": 8.1, "quality": 91},
      {"day": "Thu", "hours": 7.8, "quality": 88},
      {"day": "Fri", "hours": 6.5, "quality": 75},
      {"day": "Sat", "hours": 8.5, "quality": 93},
      {"day": "Sun", "hours": 7.9, "quality": 89},
    ];

    return SingleChildScrollView(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Sleep Patterns',
            style: AppTheme.lightTheme.textTheme.titleLarge,
          ),
          SizedBox(height: 2.h),
          Container(
            height: 40.h,
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.colorScheme.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppTheme.lightTheme.colorScheme.outline
                    .withValues(alpha: 0.2),
              ),
            ),
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: 10,
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          '${value.toInt()}h',
                          style: AppTheme.lightTheme.textTheme.bodySmall,
                        );
                      },
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        final index = value.toInt();
                        if (index >= 0 && index < sleepData.length) {
                          return Text(
                            sleepData[index]['day'],
                            style: AppTheme.lightTheme.textTheme.bodySmall,
                          );
                        }
                        return Text('');
                      },
                    ),
                  ),
                  topTitles:
                      AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles:
                      AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                borderData: FlBorderData(show: false),
                barGroups: sleepData.asMap().entries.map((entry) {
                  return BarChartGroupData(
                    x: entry.key,
                    barRods: [
                      BarChartRodData(
                        toY: entry.value['hours'],
                        color: AppTheme.lightTheme.colorScheme.secondary,
                        width: 6.w,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
          SizedBox(height: 3.h),
          _buildSleepSummaryCards(),
        ],
      ),
    );
  }

  Widget _buildSleepSummaryCards() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Card(
                child: Padding(
                  padding: EdgeInsets.all(4.w),
                  child: Column(
                    children: [
                      CustomIconWidget(
                        iconName: 'bedtime',
                        color: AppTheme.lightTheme.colorScheme.secondary,
                        size: 6.w,
                      ),
                      SizedBox(height: 1.h),
                      Text(
                        'Avg Sleep',
                        style: AppTheme.lightTheme.textTheme.bodySmall,
                      ),
                      Text(
                        '7.5 hrs',
                        style:
                            AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(width: 2.w),
            Expanded(
              child: Card(
                child: Padding(
                  padding: EdgeInsets.all(4.w),
                  child: Column(
                    children: [
                      CustomIconWidget(
                        iconName: 'star',
                        color: AppTheme.warningLight,
                        size: 6.w,
                      ),
                      SizedBox(height: 1.h),
                      Text(
                        'Sleep Quality',
                        style: AppTheme.lightTheme.textTheme.bodySmall,
                      ),
                      Text(
                        '84%',
                        style:
                            AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildVideoAnalysisTab() {
    final List<Map<String, dynamic>> analysisData = [
      {
        "date": "2025-07-29",
        "emotionScore": 75,
        "behaviorInsights": [
          "Positive facial expressions detected",
          "Good eye contact maintained",
          "Calm voice tone throughout recording"
        ],
        "recommendations": [
          "Continue current mood tracking routine",
          "Consider increasing social activities"
        ]
      },
      {
        "date": "2025-07-28",
        "emotionScore": 68,
        "behaviorInsights": [
          "Slight tension in facial muscles",
          "Lower voice volume than usual",
          "Brief moments of looking away"
        ],
        "recommendations": [
          "Practice relaxation techniques",
          "Schedule follow-up session"
        ]
      },
    ];

    return SingleChildScrollView(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'AI Behavior Analysis',
            style: AppTheme.lightTheme.textTheme.titleLarge,
          ),
          SizedBox(height: 2.h),
          ...analysisData
              .map((analysis) => _buildAnalysisCard(analysis))
              .toList(),
        ],
      ),
    );
  }

  Widget _buildAnalysisCard(Map<String, dynamic> analysis) {
    return Card(
      margin: EdgeInsets.only(bottom: 2.h),
      child: Padding(
        padding: EdgeInsets.all(4.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CustomIconWidget(
                  iconName: 'videocam',
                  color: AppTheme.lightTheme.colorScheme.primary,
                  size: 5.w,
                ),
                SizedBox(width: 2.w),
                Text(
                  'Analysis - ${analysis['date']}',
                  style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Spacer(),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                  decoration: BoxDecoration(
                    color: _getScoreColor(analysis['emotionScore'])
                        .withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Score: ${analysis['emotionScore']}%',
                    style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                      color: _getScoreColor(analysis['emotionScore']),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 2.h),
            Text(
              'Behavioral Insights:',
              style: AppTheme.lightTheme.textTheme.titleSmall,
            ),
            SizedBox(height: 1.h),
            ...(analysis['behaviorInsights'] as List)
                .map((insight) => Padding(
                      padding: EdgeInsets.only(bottom: 0.5.h),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomIconWidget(
                            iconName: 'circle',
                            color: AppTheme.lightTheme.colorScheme.primary,
                            size: 2.w,
                          ),
                          SizedBox(width: 2.w),
                          Expanded(
                            child: Text(
                              insight,
                              style: AppTheme.lightTheme.textTheme.bodyMedium,
                            ),
                          ),
                        ],
                      ),
                    ))
                .toList(),
            SizedBox(height: 2.h),
            Text(
              'Recommendations:',
              style: AppTheme.lightTheme.textTheme.titleSmall,
            ),
            SizedBox(height: 1.h),
            ...(analysis['recommendations'] as List)
                .map((recommendation) => Padding(
                      padding: EdgeInsets.only(bottom: 0.5.h),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomIconWidget(
                            iconName: 'lightbulb',
                            color: AppTheme.warningLight,
                            size: 4.w,
                          ),
                          SizedBox(width: 2.w),
                          Expanded(
                            child: Text(
                              recommendation,
                              style: AppTheme.lightTheme.textTheme.bodyMedium,
                            ),
                          ),
                        ],
                      ),
                    ))
                .toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskProgressTab() {
    final List<Map<String, dynamic>> taskData = [
      {
        "category": "Daily Mood Tracking",
        "completed": 28,
        "total": 28,
        "percentage": 100,
      },
      {
        "category": "Sleep Monitoring",
        "completed": 26,
        "total": 28,
        "percentage": 93,
      },
      {
        "category": "Video Recordings",
        "completed": 14,
        "total": 14,
        "percentage": 100,
      },
      {
        "category": "Therapy Exercises",
        "completed": 18,
        "total": 21,
        "percentage": 86,
      },
    ];

    return SingleChildScrollView(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Task Completion Overview',
            style: AppTheme.lightTheme.textTheme.titleLarge,
          ),
          SizedBox(height: 2.h),
          ...taskData.map((task) => _buildTaskCard(task)).toList(),
          SizedBox(height: 3.h),
          _buildOverallProgressCard(taskData),
        ],
      ),
    );
  }

  Widget _buildTaskCard(Map<String, dynamic> task) {
    final double progress = task['percentage'] / 100.0;

    return Card(
      margin: EdgeInsets.only(bottom: 2.h),
      child: Padding(
        padding: EdgeInsets.all(4.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    task['category'],
                    style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Text(
                  '${task['completed']}/${task['total']}',
                  style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            SizedBox(height: 2.h),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: AppTheme.lightTheme.colorScheme.primary
                  .withValues(alpha: 0.2),
              valueColor: AlwaysStoppedAnimation<Color>(
                _getProgressColor(task['percentage']),
              ),
            ),
            SizedBox(height: 1.h),
            Text(
              '${task['percentage']}% Complete',
              style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                color: _getProgressColor(task['percentage']),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOverallProgressCard(List<Map<String, dynamic>> taskData) {
    final double overallProgress =
        taskData.fold(0.0, (sum, task) => sum + task['percentage']) /
            taskData.length;

    return Card(
      color: AppTheme.lightTheme.colorScheme.primary.withValues(alpha: 0.1),
      child: Padding(
        padding: EdgeInsets.all(4.w),
        child: Column(
          children: [
            Row(
              children: [
                CustomIconWidget(
                  iconName: 'assessment',
                  color: AppTheme.lightTheme.colorScheme.primary,
                  size: 6.w,
                ),
                SizedBox(width: 3.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Overall Progress',
                        style:
                            AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        'Patient engagement and task completion',
                        style: AppTheme.lightTheme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                Text(
                  '${overallProgress.toInt()}%',
                  style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppTheme.lightTheme.colorScheme.primary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getScoreColor(int score) {
    if (score >= 80) return AppTheme.successLight;
    if (score >= 60) return AppTheme.warningLight;
    return AppTheme.errorLight;
  }

  Color _getProgressColor(int percentage) {
    if (percentage >= 90) return AppTheme.successLight;
    if (percentage >= 70) return AppTheme.warningLight;
    return AppTheme.errorLight;
  }

  void _exportPatientReport() {
    // Export functionality would be implemented here
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Patient report exported successfully'),
        backgroundColor: AppTheme.successLight,
      ),
    );
  }
}
