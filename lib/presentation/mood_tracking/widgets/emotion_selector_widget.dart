import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class EmotionSelectorWidget extends StatefulWidget {
  final String? selectedEmotion;
  final Function(String) onEmotionSelected;

  const EmotionSelectorWidget({
    Key? key,
    this.selectedEmotion,
    required this.onEmotionSelected,
  }) : super(key: key);

  @override
  State<EmotionSelectorWidget> createState() => _EmotionSelectorWidgetState();
}

class _EmotionSelectorWidgetState extends State<EmotionSelectorWidget>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  String? _selectedEmotion;

  final List<Map<String, dynamic>> emotions = [
    {
      'name': 'sad',
      'icon': 'sentiment_very_dissatisfied',
      'color': const Color(0xFFE57373),
      'label': 'Sad'
    },
    {
      'name': 'normal',
      'icon': 'sentiment_neutral',
      'color': const Color(0xFFFFB74D),
      'label': 'Normal'
    },
    {
      'name': 'happy',
      'icon': 'sentiment_satisfied',
      'color': const Color(0xFF81C784),
      'label': 'Happy'
    },
    {
      'name': 'excited',
      'icon': 'sentiment_very_satisfied',
      'color': const Color(0xFFB39DDB),
      'label': 'Excited'
    },
  ];

  @override
  void initState() {
    super.initState();
    _selectedEmotion = widget.selectedEmotion;
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.1,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _selectEmotion(String emotion) {
    HapticFeedback.lightImpact();
    setState(() {
      _selectedEmotion = emotion;
    });
    _animationController.forward().then((_) {
      _animationController.reverse();
    });
    widget.onEmotionSelected(emotion);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 3.h),
      child: Column(
        children: [
          Text(
            'How are you feeling right now?',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.onSurface,
                  fontWeight: FontWeight.w500,
                ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 3.h),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 3.w,
              mainAxisSpacing: 2.h,
              childAspectRatio: 1.2,
            ),
            itemCount: emotions.length,
            itemBuilder: (context, index) {
              final emotion = emotions[index];
              final isSelected = _selectedEmotion == emotion['name'];

              return GestureDetector(
                onTap: () => _selectEmotion(emotion['name']),
                child: AnimatedBuilder(
                  animation: _scaleAnimation,
                  builder: (context, child) {
                    return Transform.scale(
                      scale: isSelected ? _scaleAnimation.value : 1.0,
                      child: Container(
                        decoration: BoxDecoration(
                          color: isSelected
                              ? emotion['color'].withValues(alpha: 0.2)
                              : AppTheme.lightTheme.colorScheme.surface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isSelected
                                ? emotion['color']
                                : AppTheme.lightTheme.colorScheme.outline
                                    .withValues(alpha: 0.3),
                            width: isSelected ? 2 : 1,
                          ),
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color:
                                        emotion['color'].withValues(alpha: 0.3),
                                    blurRadius: 8,
                                    offset: const Offset(0, 4),
                                  ),
                                ]
                              : [
                                  BoxShadow(
                                    color: AppTheme.shadowLight,
                                    blurRadius: 4,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomIconWidget(
                              iconName: emotion['icon'],
                              size: 8.w,
                              color: isSelected
                                  ? emotion['color']
                                  : AppTheme.lightTheme.colorScheme.onSurface
                                      .withValues(alpha: 0.7),
                            ),
                            SizedBox(height: 1.h),
                            Text(
                              emotion['label'],
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: isSelected
                                        ? emotion['color']
                                        : AppTheme
                                            .lightTheme.colorScheme.onSurface,
                                    fontWeight: isSelected
                                        ? FontWeight.w600
                                        : FontWeight.w400,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
