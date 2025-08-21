import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class AlertBadgeWidget extends StatelessWidget {
  final String alertType;
  final String message;
  final int priority; // 1 = high, 2 = medium, 3 = low

  const AlertBadgeWidget({
    Key? key,
    required this.alertType,
    required this.message,
    required this.priority,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: _getAlertColor().withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: _getAlertColor().withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomIconWidget(
            iconName: _getAlertIcon(),
            color: _getAlertColor(),
            size: 4.w,
          ),
          SizedBox(width: 2.w),
          Flexible(
            child: Text(
              message,
              style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                color: _getAlertColor(),
                fontWeight: FontWeight.w500,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Color _getAlertColor() {
    switch (priority) {
      case 1: // High priority
        return AppTheme.errorLight;
      case 2: // Medium priority
        return AppTheme.warningLight;
      case 3: // Low priority
        return AppTheme.lightTheme.colorScheme.primary;
      default:
        return AppTheme.lightTheme.colorScheme.onSurface.withValues(alpha: 0.6);
    }
  }

  String _getAlertIcon() {
    switch (alertType.toLowerCase()) {
      case 'mood':
        return 'sentiment_dissatisfied';
      case 'sleep':
        return 'bedtime_off';
      case 'task':
        return 'assignment_late';
      case 'video':
        return 'videocam_off';
      case 'general':
        return 'warning';
      default:
        return 'info';
    }
  }
}
