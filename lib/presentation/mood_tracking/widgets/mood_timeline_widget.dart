import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class MoodTimelineWidget extends StatefulWidget {
  final List<Map<String, dynamic>> moodEntries;
  final Function(Map<String, dynamic>) onEditEntry;
  final Function(Map<String, dynamic>) onDeleteEntry;

  const MoodTimelineWidget({
    Key? key,
    required this.moodEntries,
    required this.onEditEntry,
    required this.onDeleteEntry,
  }) : super(key: key);

  @override
  State<MoodTimelineWidget> createState() => _MoodTimelineWidgetState();
}

class _MoodTimelineWidgetState extends State<MoodTimelineWidget> {
  final Map<String, Color> emotionColors = {
    'sad': const Color(0xFFE57373),
    'normal': const Color(0xFFFFB74D),
    'happy': const Color(0xFF81C784),
    'excited': const Color(0xFFB39DDB),
  };

  final Map<String, String> emotionIcons = {
    'sad': 'sentiment_very_dissatisfied',
    'normal': 'sentiment_neutral',
    'happy': 'sentiment_satisfied',
    'excited': 'sentiment_very_satisfied',
  };

  String _formatTime(DateTime time) {
    final hour =
        time.hour == 0 ? 12 : (time.hour > 12 ? time.hour - 12 : time.hour);
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $period';
  }

  void _showEntryActions(Map<String, dynamic> entry) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.lightTheme.colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(4.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 12.w,
                height: 0.5.h,
                decoration: BoxDecoration(
                  color: AppTheme.lightTheme.colorScheme.outline
                      .withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              SizedBox(height: 3.h),
              ListTile(
                leading: CustomIconWidget(
                  iconName: 'edit',
                  size: 6.w,
                  color: AppTheme.lightTheme.colorScheme.primary,
                ),
                title: Text(
                  'Edit Entry',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.onSurface,
                      ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  widget.onEditEntry(entry);
                },
              ),
              ListTile(
                leading: CustomIconWidget(
                  iconName: 'delete',
                  size: 6.w,
                  color: AppTheme.errorLight,
                ),
                title: Text(
                  'Delete Entry',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppTheme.errorLight,
                      ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  widget.onDeleteEntry(entry);
                },
              ),
              SizedBox(height: 2.h),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.moodEntries.isEmpty) {
      return Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 3.h),
        child: Column(
          children: [
            CustomIconWidget(
              iconName: 'timeline',
              size: 12.w,
              color: AppTheme.lightTheme.colorScheme.onSurface
                  .withValues(alpha: 0.3),
            ),
            SizedBox(height: 2.h),
            Text(
              'No mood entries today',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.lightTheme.colorScheme.onSurface
                        .withValues(alpha: 0.7),
                  ),
            ),
            SizedBox(height: 1.h),
            Text(
              'Your mood entries will appear here',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppTheme.lightTheme.colorScheme.onSurface
                        .withValues(alpha: 0.5),
                  ),
            ),
          ],
        ),
      );
    }

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Today\'s Entries',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.onSurface,
                  fontWeight: FontWeight.w500,
                ),
          ),
          SizedBox(height: 2.h),
          SizedBox(
            height: 12.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: widget.moodEntries.length,
              separatorBuilder: (context, index) => SizedBox(width: 3.w),
              itemBuilder: (context, index) {
                final entry = widget.moodEntries[index];
                final emotion = entry['emotion'] as String;
                final time = entry['time'] as DateTime;
                final note = entry['note'] as String?;

                return GestureDetector(
                  onTap: () => _showEntryActions(entry),
                  child: Container(
                    width: 25.w,
                    padding: EdgeInsets.all(3.w),
                    decoration: BoxDecoration(
                      color: emotionColors[emotion]?.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: emotionColors[emotion] ??
                            AppTheme.lightTheme.colorScheme.outline,
                        width: 1,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomIconWidget(
                          iconName:
                              emotionIcons[emotion] ?? 'sentiment_neutral',
                          size: 6.w,
                          color: emotionColors[emotion] ??
                              AppTheme.lightTheme.colorScheme.onSurface,
                        ),
                        SizedBox(height: 1.h),
                        Text(
                          _formatTime(time),
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(
                                color:
                                    AppTheme.lightTheme.colorScheme.onSurface,
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                        if (note != null && note.isNotEmpty) ...[
                          SizedBox(height: 0.5.h),
                          CustomIconWidget(
                            iconName: 'note',
                            size: 3.w,
                            color: AppTheme.lightTheme.colorScheme.onSurface
                                .withValues(alpha: 0.7),
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            'Tap any entry to edit or delete',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.onSurface
                      .withValues(alpha: 0.7),
                ),
          ),
        ],
      ),
    );
  }
}
