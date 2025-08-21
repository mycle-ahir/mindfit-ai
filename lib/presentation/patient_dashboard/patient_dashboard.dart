import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/bottom_navigation_widget.dart';
import './widgets/greeting_header_widget.dart';
import './widgets/mood_summary_widget.dart';
import './widgets/sleep_score_widget.dart';
import './widgets/upcoming_tasks_widget.dart';
import './widgets/weekly_progress_widget.dart';

class PatientDashboard extends StatefulWidget {
  const PatientDashboard({super.key});

  @override
  State<PatientDashboard> createState() => _PatientDashboardState();
}

class _PatientDashboardState extends State<PatientDashboard> {
  int _currentBottomNavIndex = 0;
  bool _isRefreshing = false;

  // Mock data for the dashboard
  final String _userName = "Sarah Johnson";
  final DateTime _currentDate = DateTime.now();

  final List<Map<String, dynamic>> _moodEntries = [
    {
      "id": 1,
      "mood": "happy",
      "time": "9:30 AM",
      "notes": "Feeling great after morning workout",
      "timestamp": DateTime.now().subtract(Duration(hours: 6)),
    },
    {
      "id": 2,
      "mood": "normal",
      "time": "1:15 PM",
      "notes": "Lunch break, feeling okay",
      "timestamp": DateTime.now().subtract(Duration(hours: 2)),
    },
    {
      "id": 3,
      "mood": "excited",
      "time": "4:45 PM",
      "notes": "Got good news from doctor",
      "timestamp": DateTime.now().subtract(Duration(minutes: 30)),
    },
  ];

  final List<Map<String, dynamic>> _upcomingTasks = [
    {
      "id": 1,
      "title": "Take morning medication",
      "time": "8:00 AM tomorrow",
      "priority": "high",
      "completed": false,
      "category": "medication",
    },
    {
      "id": 2,
      "title": "Complete mood journal entry",
      "time": "7:00 PM today",
      "priority": "medium",
      "completed": false,
      "category": "tracking",
    },
    {
      "id": 3,
      "title": "Practice breathing exercises",
      "time": "6:30 PM today",
      "priority": "low",
      "completed": true,
      "category": "wellness",
    },
    {
      "id": 4,
      "title": "Schedule therapy appointment",
      "time": "Tomorrow",
      "priority": "high",
      "completed": false,
      "category": "appointment",
    },
    {
      "id": 5,
      "title": "Review sleep tracking data",
      "time": "This weekend",
      "priority": "medium",
      "completed": false,
      "category": "analysis",
    },
  ];

  final Map<String, dynamic> _sleepData = {
    "score": 78.0,
    "hours": "7h 23m",
    "quality": "Good quality",
    "bedtime": "10:45 PM",
    "wakeTime": "6:08 AM",
    "weeklyData": [72.0, 68.0, 75.0, 82.0, 78.0, 85.0, 78.0],
  };

  final Map<String, dynamic> _progressData = {
    "daily": [65.0, 72.0, 68.0, 78.0, 82.0, 75.0, 88.0],
    "weekly": [70.0, 75.0, 82.0, 78.0],
    "monthly": [68.0, 72.0, 78.0, 82.0, 85.0, 88.0],
  };

  Future<void> _handleRefresh() async {
    setState(() {
      _isRefreshing = true;
    });

    // Simulate API call delay
    await Future.delayed(Duration(seconds: 2));

    setState(() {
      _isRefreshing = false;
    });

    // Show success feedback
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Dashboard data refreshed successfully'),
        backgroundColor: AppTheme.lightTheme.colorScheme.secondary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  void _handleQuickMoodEntry() {
    _showMoodEntryModal();
  }

  void _showMoodEntryModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: 50.h,
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.colorScheme.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Padding(
          padding: EdgeInsets.all(4.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 12.w,
                  height: 0.5.h,
                  decoration: BoxDecoration(
                    color: AppTheme.lightTheme.colorScheme.outline,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              SizedBox(height: 3.h),
              Text(
                'How are you feeling?',
                style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppTheme.lightTheme.colorScheme.onSurface,
                ),
              ),
              SizedBox(height: 3.h),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 3.w,
                  mainAxisSpacing: 2.h,
                  childAspectRatio: 1.2,
                  children: [
                    _buildMoodOption('sad', 'Sad', Color(0xFF6B73FF)),
                    _buildMoodOption('normal', 'Normal', Color(0xFFFFB800)),
                    _buildMoodOption('happy', 'Happy', Color(0xFF00D4AA)),
                    _buildMoodOption('excited', 'Excited', Color(0xFFFF6B6B)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMoodOption(String mood, String label, Color color) {
    String iconName;
    switch (mood) {
      case 'sad':
        iconName = 'sentiment_very_dissatisfied';
        break;
      case 'normal':
        iconName = 'sentiment_neutral';
        break;
      case 'happy':
        iconName = 'sentiment_satisfied_alt';
        break;
      case 'excited':
        iconName = 'sentiment_very_satisfied';
        break;
      default:
        iconName = 'sentiment_neutral';
    }

    return GestureDetector(
      onTap: () {
        Navigator.pop(context);
        Navigator.pushNamed(context, '/mood-tracking');
      },
      child: Container(
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: color.withValues(alpha: 0.3),
            width: 2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomIconWidget(
              iconName: iconName,
              color: color,
              size: 48,
            ),
            SizedBox(height: 1.h),
            Text(
              label,
              style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleTaskToggle(int taskId, bool completed) {
    setState(() {
      final taskIndex =
          _upcomingTasks.indexWhere((task) => task['id'] == taskId);
      if (taskIndex != -1) {
        _upcomingTasks[taskIndex]['completed'] = completed;
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content:
            Text(completed ? 'Task completed!' : 'Task marked as incomplete'),
        backgroundColor: completed
            ? AppTheme.lightTheme.colorScheme.secondary
            : AppTheme.lightTheme.colorScheme.onSurfaceVariant,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  void _handleBottomNavTap(int index) {
    setState(() {
      _currentBottomNavIndex = index;
    });

    switch (index) {
      case 0:
        // Already on dashboard
        break;
      case 1:
        Navigator.pushNamed(context, '/mood-tracking');
        break;
      case 2:
        // Navigate to sleep tracking (not implemented in this screen)
        break;
      case 3:
        Navigator.pushNamed(context, '/profile-dashboard');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      body: RefreshIndicator(
        onRefresh: _handleRefresh,
        color: AppTheme.lightTheme.colorScheme.primary,
        backgroundColor: AppTheme.lightTheme.colorScheme.surface,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: GreetingHeaderWidget(
                userName: _userName,
                currentDate: _currentDate,
                onQuickMoodEntry: _handleQuickMoodEntry,
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(height: 2.h),
            ),
            SliverToBoxAdapter(
              child: MoodSummaryWidget(
                moodEntries: _moodEntries,
                onViewAll: () => Navigator.pushNamed(context, '/mood-tracking'),
              ),
            ),
            SliverToBoxAdapter(
              child: UpcomingTasksWidget(
                tasks: _upcomingTasks,
                onTaskToggle: _handleTaskToggle,
                onViewAll: () {
                  // Navigate to tasks screen (not implemented)
                },
              ),
            ),
            SliverToBoxAdapter(
              child: SleepScoreWidget(
                sleepData: _sleepData,
                onTap: () {
                  // Navigate to sleep tracking screen (not implemented)
                },
              ),
            ),
            SliverToBoxAdapter(
              child: WeeklyProgressWidget(
                progressData: _progressData,
                onViewDetails: () =>
                    Navigator.pushNamed(context, '/profile-dashboard'),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(height: 10.h), // Bottom padding for FAB
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationWidget(
        currentIndex: _currentBottomNavIndex,
        onTap: _handleBottomNavTap,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(context, '/video-recording'),
        backgroundColor: AppTheme.lightTheme.colorScheme.secondary,
        foregroundColor: AppTheme.lightTheme.colorScheme.onSecondary,
        icon: CustomIconWidget(
          iconName: 'videocam',
          color: AppTheme.lightTheme.colorScheme.onSecondary,
          size: 24,
        ),
        label: Text(
          'Record Video',
          style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
            color: AppTheme.lightTheme.colorScheme.onSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
