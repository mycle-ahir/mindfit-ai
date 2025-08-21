import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class RecordingControlsWidget extends StatefulWidget {
  final bool isRecording;
  final int recordingDuration;
  final VoidCallback onRecordPressed;
  final VoidCallback onStopPressed;
  final bool isProcessing;

  const RecordingControlsWidget({
    super.key,
    required this.isRecording,
    required this.recordingDuration,
    required this.onRecordPressed,
    required this.onStopPressed,
    required this.isProcessing,
  });

  @override
  State<RecordingControlsWidget> createState() =>
      _RecordingControlsWidgetState();
}

class _RecordingControlsWidgetState extends State<RecordingControlsWidget>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.2,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void didUpdateWidget(RecordingControlsWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isRecording && !oldWidget.isRecording) {
      _pulseController.repeat(reverse: true);
    } else if (!widget.isRecording && oldWidget.isRecording) {
      _pulseController.stop();
      _pulseController.reset();
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100.w,
      height: 20.h,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.transparent,
            Colors.black.withValues(alpha: 0.7),
          ],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Audio waveform visualization
          if (widget.isRecording)
            Container(
              margin: EdgeInsets.only(bottom: 2.h),
              child: _buildAudioWaveform(),
            ),

          // Recording timer
          if (widget.isRecording)
            Container(
              margin: EdgeInsets.only(bottom: 2.h),
              child: Text(
                _formatDuration(widget.recordingDuration),
                style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

          // Record/Stop button
          GestureDetector(
            onTap: widget.isProcessing
                ? null
                : (widget.isRecording
                    ? widget.onStopPressed
                    : widget.onRecordPressed),
            child: AnimatedBuilder(
              animation: _pulseAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: widget.isRecording ? _pulseAnimation.value : 1.0,
                  child: Container(
                    width: 20.w,
                    height: 20.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: widget.isProcessing
                          ? AppTheme.lightTheme.colorScheme.onSurfaceVariant
                          : (widget.isRecording
                              ? AppTheme.errorLight
                              : AppTheme.errorLight),
                      border: Border.all(
                        color: Colors.white,
                        width: 4,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: widget.isProcessing
                        ? Center(
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 3,
                            ),
                          )
                        : (widget.isRecording
                            ? CustomIconWidget(
                                iconName: 'stop',
                                color: Colors.white,
                                size: 8.w,
                              )
                            : Container(
                                width: 12.w,
                                height: 12.w,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                              )),
                  ),
                );
              },
            ),
          ),

          // Processing indicator
          if (widget.isProcessing)
            Container(
              margin: EdgeInsets.only(top: 2.h),
              child: Text(
                'Processing recording...',
                style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                  color: Colors.white,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildAudioWaveform() {
    return Container(
      height: 6.h,
      width: 60.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(20, (index) {
          return AnimatedContainer(
            duration: Duration(milliseconds: 200 + (index * 50)),
            width: 1.w,
            height: (2 + (index % 4) * 1.5).h,
            decoration: BoxDecoration(
              color: AppTheme.successLight,
              borderRadius: BorderRadius.circular(2),
            ),
          );
        }),
      ),
    );
  }

  String _formatDuration(int seconds) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }
}
