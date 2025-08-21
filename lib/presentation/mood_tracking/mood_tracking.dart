import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/emotion_selector_widget.dart';
import './widgets/mood_context_widget.dart';
import './widgets/mood_timeline_widget.dart';
import './widgets/session_header_widget.dart';
import './widgets/time_picker_widget.dart';

class MoodTracking extends StatefulWidget {
  const MoodTracking({Key? key}) : super(key: key);

  @override
  State<MoodTracking> createState() => _MoodTrackingState();
}

class _MoodTrackingState extends State<MoodTracking> {
  String? _selectedEmotion;
  String _moodNote = '';
  DateTime _selectedTime = DateTime.now();
  bool _isLoading = false;
  int _currentSession = 1;
  final int _totalSessions = 4;

  // Mock data for today's mood entries
  final List<Map<String, dynamic>> _todayEntries = [
    {
      'id': 1,
      'emotion': 'happy',
      'time': DateTime.now().subtract(const Duration(hours: 3)),
      'note': 'Had a great morning walk and felt energized',
    },
    {
      'id': 2,
      'emotion': 'normal',
      'time': DateTime.now().subtract(const Duration(hours: 6)),
      'note': 'Just woke up, feeling okay',
    },
  ];

  @override
  void initState() {
    super.initState();
    _currentSession = _todayEntries.length + 1;
  }

  void _onEmotionSelected(String emotion) {
    setState(() {
      _selectedEmotion = emotion;
    });
    HapticFeedback.selectionClick();
  }

  void _onMoodNoteChanged(String note) {
    setState(() {
      _moodNote = note;
    });
  }

  void _onTimeChanged(DateTime time) {
    setState(() {
      _selectedTime = time;
    });
  }

  Future<void> _saveMoodEntry() async {
    if (_selectedEmotion == null) {
      Fluttertoast.showToast(
        msg: "Please select how you're feeling",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: AppTheme.warningLight,
        textColor: Colors.white,
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    // Add new entry to today's entries
    final newEntry = {
      'id': _todayEntries.length + 1,
      'emotion': _selectedEmotion!,
      'time': _selectedTime,
      'note': _moodNote.isNotEmpty ? _moodNote : null,
    };

    setState(() {
      _todayEntries.insert(0, newEntry);
      _currentSession = _todayEntries.length + 1;
      _isLoading = false;
      _selectedEmotion = null;
      _moodNote = '';
      _selectedTime = DateTime.now();
    });

    HapticFeedback.heavyImpact();

    // Show success message with encouraging content
    final encouragingMessages = [
      "Great job tracking your mood! 🌟",
      "You're building healthy habits! 💪",
      "Every entry helps you understand yourself better! 🧠",
      "Keep up the amazing work! ✨",
    ];

    Fluttertoast.showToast(
      msg: encouragingMessages[(newEntry['id'] as int) % encouragingMessages.length],
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppTheme.successLight,
      textColor: Colors.white,
    );
  }

  void _onEditEntry(Map<String, dynamic> entry) {
    setState(() {
      _selectedEmotion = entry['emotion'];
      _selectedTime = entry['time'];
      _moodNote = entry['note'] ?? '';
    });

    Fluttertoast.showToast(
      msg: "Entry loaded for editing",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppTheme.lightTheme.colorScheme.primary,
      textColor: Colors.white,
    );
  }

  void _onDeleteEntry(Map<String, dynamic> entry) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.lightTheme.colorScheme.surface,
        title: Text(
          'Delete Entry',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
        ),
        content: Text(
          'Are you sure you want to delete this mood entry? This action cannot be undone.',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onSurface,
              ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style:
                  TextStyle(color: AppTheme.lightTheme.colorScheme.onSurface),
            ),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _todayEntries.removeWhere((e) => e['id'] == entry['id']);
                _currentSession = _todayEntries.length + 1;
              });
              Navigator.pop(context);
              Fluttertoast.showToast(
                msg: "Entry deleted successfully",
                toastLength: Toast.LENGTH_SHORT,
                gravity: ToastGravity.BOTTOM,
                backgroundColor: AppTheme.errorLight,
                textColor: Colors.white,
              );
            },
            child: Text(
              'Delete',
              style: TextStyle(color: AppTheme.errorLight),
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToHistory() {
    Fluttertoast.showToast(
      msg: "Mood history feature coming soon!",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppTheme.lightTheme.colorScheme.primary,
      textColor: Colors.white,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            SessionHeaderWidget(
              currentSession: _currentSession,
              totalSessions: _totalSessions,
              onBackPressed: () =>
                  Navigator.pushNamed(context, '/patient-dashboard'),
              onHistoryPressed: _navigateToHistory,
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    EmotionSelectorWidget(
                      selectedEmotion: _selectedEmotion,
                      onEmotionSelected: _onEmotionSelected,
                    ),
                    MoodContextWidget(
                      initialText: _moodNote,
                      onTextChanged: _onMoodNoteChanged,
                    ),
                    TimePickerWidget(
                      selectedTime: _selectedTime,
                      onTimeChanged: _onTimeChanged,
                    ),
                    SizedBox(height: 2.h),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                      child: ElevatedButton(
                        onPressed: _selectedEmotion != null && !_isLoading
                            ? _saveMoodEntry
                            : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _selectedEmotion != null
                              ? AppTheme.lightTheme.colorScheme.primary
                              : AppTheme.lightTheme.colorScheme.onSurface
                                  .withValues(alpha: 0.3),
                          foregroundColor:
                              AppTheme.lightTheme.colorScheme.onPrimary,
                          padding: EdgeInsets.symmetric(vertical: 3.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: _selectedEmotion != null ? 2 : 0,
                        ),
                        child: _isLoading
                            ? SizedBox(
                                height: 5.w,
                                width: 5.w,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    AppTheme.lightTheme.colorScheme.onPrimary,
                                  ),
                                ),
                              )
                            : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CustomIconWidget(
                                    iconName: 'save',
                                    size: 5.w,
                                    color: _selectedEmotion != null
                                        ? AppTheme
                                            .lightTheme.colorScheme.onPrimary
                                        : AppTheme
                                            .lightTheme.colorScheme.onSurface
                                            .withValues(alpha: 0.5),
                                  ),
                                  SizedBox(width: 2.w),
                                  Text(
                                    'Save Entry',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyLarge
                                        ?.copyWith(
                                          color: _selectedEmotion != null
                                              ? AppTheme.lightTheme.colorScheme
                                                  .onPrimary
                                              : AppTheme.lightTheme.colorScheme
                                                  .onSurface
                                                  .withValues(alpha: 0.5),
                                          fontWeight: FontWeight.w600,
                                        ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                    SizedBox(height: 3.h),
                    MoodTimelineWidget(
                      moodEntries: _todayEntries,
                      onEditEntry: _onEditEntry,
                      onDeleteEntry: _onDeleteEntry,
                    ),
                    SizedBox(height: 2.h),
                    if (_currentSession <= _totalSessions)
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 4.w),
                        padding: EdgeInsets.all(3.w),
                        decoration: BoxDecoration(
                          color: AppTheme.lightTheme.colorScheme.primary
                              .withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppTheme.lightTheme.colorScheme.primary
                                .withValues(alpha: 0.3),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            CustomIconWidget(
                              iconName: 'lightbulb',
                              size: 5.w,
                              color: AppTheme.lightTheme.colorScheme.primary,
                            ),
                            SizedBox(width: 3.w),
                            Expanded(
                              child: Text(
                                'Tip: Regular mood tracking helps identify patterns and triggers in your mental health journey.',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      color: AppTheme
                                          .lightTheme.colorScheme.primary,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    SizedBox(height: 3.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}