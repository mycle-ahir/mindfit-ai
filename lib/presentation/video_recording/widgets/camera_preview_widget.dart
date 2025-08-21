import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';

class CameraPreviewWidget extends StatelessWidget {
  final CameraController? cameraController;
  final bool isRecording;
  final bool isFaceDetected;
  final String faceDetectionStatus;

  const CameraPreviewWidget({
    super.key,
    required this.cameraController,
    required this.isRecording,
    required this.isFaceDetected,
    required this.faceDetectionStatus,
  });

  @override
  Widget build(BuildContext context) {
    if (cameraController == null || !cameraController!.value.isInitialized) {
      return Container(
        width: 100.w,
        height: 100.h,
        color: AppTheme.lightTheme.colorScheme.surface,
        child: Center(
          child: CircularProgressIndicator(
            color: AppTheme.lightTheme.primaryColor,
          ),
        ),
      );
    }

    return Container(
      width: 100.w,
      height: 100.h,
      child: Stack(
        children: [
          // Camera preview
          Positioned.fill(
            child: CameraPreview(cameraController!),
          ),

          // Face detection overlay
          if (isRecording)
            Positioned.fill(
              child: _buildFaceDetectionOverlay(),
            ),

          // Recording indicator
          if (isRecording)
            Positioned(
              top: 8.h,
              left: 4.w,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                decoration: BoxDecoration(
                  color: AppTheme.errorLight.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 2.w,
                      height: 2.w,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: 2.w),
                    Text(
                      'REC',
                      style:
                          AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildFaceDetectionOverlay() {
    Color frameColor;
    String statusText;

    switch (faceDetectionStatus) {
      case 'good':
        frameColor = AppTheme.successLight;
        statusText = 'Face detected - Good positioning';
        break;
      case 'suboptimal':
        frameColor = AppTheme.warningLight;
        statusText = 'Face detected - Adjust position';
        break;
      case 'not_detected':
        frameColor = AppTheme.errorLight;
        statusText = 'No face detected';
        break;
      default:
        frameColor = AppTheme.lightTheme.primaryColor;
        statusText = 'Detecting face...';
    }

    return Stack(
      children: [
        // Face detection frame
        Center(
          child: Container(
            width: 60.w,
            height: 40.h,
            decoration: BoxDecoration(
              border: Border.all(
                color: frameColor,
                width: 3,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),

        // Status text
        Positioned(
          bottom: 25.h,
          left: 0,
          right: 0,
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 8.w),
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              statusText,
              textAlign: TextAlign.center,
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
