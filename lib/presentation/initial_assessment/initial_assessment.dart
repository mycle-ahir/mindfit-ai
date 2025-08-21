import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/assessment_header_widget.dart';
import './widgets/completion_screen_widget.dart';
import './widgets/navigation_buttons_widget.dart';
import './widgets/progress_indicator_widget.dart';
import './widgets/question_card_widget.dart';
import './widgets/review_screen_widget.dart';

class InitialAssessment extends StatefulWidget {
  const InitialAssessment({super.key});

  @override
  State<InitialAssessment> createState() => _InitialAssessmentState();
}

class _InitialAssessmentState extends State<InitialAssessment> {
  final PageController _pageController = PageController();
  int _currentQuestionIndex = 0;
  bool _showReviewScreen = false;
  bool _showCompletionScreen = false;
  bool _isSubmitting = false;

  final List<Map<String, dynamic>> _questions = [
    {
      "id": 1,
      "question":
          "Over the past two weeks, how often have you been bothered by little interest or pleasure in doing things?",
      "type": "rating_scale",
      "options": ["1", "2", "3", "4", "5"],
      "required": true,
      "answer": null,
    },
    {
      "id": 2,
      "question":
          "How often have you been feeling down, depressed, or hopeless?",
      "type": "rating_scale",
      "options": ["1", "2", "3", "4", "5"],
      "required": true,
      "answer": null,
    },
    {
      "id": 3,
      "question":
          "Do you have trouble falling or staying asleep, or sleeping too much?",
      "type": "yes_no",
      "options": ["Yes", "No"],
      "required": true,
      "answer": null,
    },
    {
      "id": 4,
      "question": "How would you describe your energy levels recently?",
      "type": "multiple_choice",
      "options": [
        "Very low energy",
        "Low energy",
        "Normal energy",
        "High energy",
        "Very high energy"
      ],
      "required": true,
      "answer": null,
    },
    {
      "id": 5,
      "question": "Have you experienced changes in your appetite or weight?",
      "type": "multiple_choice",
      "options": [
        "Significant weight loss",
        "Some weight loss",
        "No change",
        "Some weight gain",
        "Significant weight gain"
      ],
      "required": true,
      "answer": null,
    },
    {
      "id": 6,
      "question":
          "How often do you feel bad about yourself or that you are a failure?",
      "type": "rating_scale",
      "options": ["1", "2", "3", "4", "5"],
      "required": true,
      "answer": null,
    },
    {
      "id": 7,
      "question":
          "Do you have trouble concentrating on things like reading or watching TV?",
      "type": "yes_no",
      "options": ["Yes", "No"],
      "required": true,
      "answer": null,
    },
    {
      "id": 8,
      "question": "How would you rate your overall mood in the past week?",
      "type": "rating_scale",
      "options": ["1", "2", "3", "4", "5"],
      "required": true,
      "answer": null,
    },
    {
      "id": 9,
      "question":
          "Have you had thoughts of hurting yourself or that you would be better off dead?",
      "type": "yes_no",
      "options": ["Yes", "No"],
      "required": true,
      "answer": null,
    },
    {
      "id": 10,
      "question": "How often do you feel anxious or worried?",
      "type": "multiple_choice",
      "options": ["Never", "Rarely", "Sometimes", "Often", "Always"],
      "required": true,
      "answer": null,
    },
    {
      "id": 11,
      "question":
          "Do you find it difficult to make decisions, even small ones?",
      "type": "yes_no",
      "options": ["Yes", "No"],
      "required": false,
      "answer": null,
    },
    {
      "id": 12,
      "question":
          "How satisfied are you with your current social relationships?",
      "type": "rating_scale",
      "options": ["1", "2", "3", "4", "5"],
      "required": true,
      "answer": null,
    },
    {
      "id": 13,
      "question":
          "Have you experienced any major life changes or stressful events recently?",
      "type": "multiple_choice",
      "options": [
        "No major changes",
        "Minor changes",
        "Moderate changes",
        "Major changes",
        "Extremely stressful events"
      ],
      "required": true,
      "answer": null,
    },
    {
      "id": 14,
      "question": "How often do you engage in physical exercise or activities?",
      "type": "multiple_choice",
      "options": [
        "Never",
        "Rarely (1-2 times/month)",
        "Sometimes (1-2 times/week)",
        "Often (3-4 times/week)",
        "Daily"
      ],
      "required": false,
      "answer": null,
    },
    {
      "id": 15,
      "question": "Do you feel hopeful about your future?",
      "type": "rating_scale",
      "options": ["1", "2", "3", "4", "5"],
      "required": true,
      "answer": null,
    },
    {
      "id": 16,
      "question": "How often do you feel overwhelmed by daily tasks?",
      "type": "multiple_choice",
      "options": ["Never", "Rarely", "Sometimes", "Often", "Always"],
      "required": true,
      "answer": null,
    },
    {
      "id": 17,
      "question":
          "Do you have a support system of family or friends you can talk to?",
      "type": "yes_no",
      "options": ["Yes", "No"],
      "required": true,
      "answer": null,
    },
    {
      "id": 18,
      "question": "How would you rate your overall physical health?",
      "type": "rating_scale",
      "options": ["1", "2", "3", "4", "5"],
      "required": false,
      "answer": null,
    },
    {
      "id": 19,
      "question":
          "Have you previously received treatment for mental health concerns?",
      "type": "multiple_choice",
      "options": [
        "Never",
        "Yes, therapy only",
        "Yes, medication only",
        "Yes, both therapy and medication",
        "Currently receiving treatment"
      ],
      "required": true,
      "answer": null,
    },
    {
      "id": 20,
      "question":
          "How often do you use alcohol or substances to cope with stress?",
      "type": "multiple_choice",
      "options": ["Never", "Rarely", "Sometimes", "Often", "Daily"],
      "required": true,
      "answer": null,
    },
    {
      "id": 21,
      "question":
          "Do you feel like you have control over your life circumstances?",
      "type": "rating_scale",
      "options": ["1", "2", "3", "4", "5"],
      "required": true,
      "answer": null,
    },
    {
      "id": 22,
      "question":
          "How often do you experience physical symptoms like headaches or stomach problems?",
      "type": "multiple_choice",
      "options": ["Never", "Rarely", "Sometimes", "Often", "Daily"],
      "required": false,
      "answer": null,
    },
    {
      "id": 23,
      "question": "Do you feel comfortable seeking help when you need it?",
      "type": "yes_no",
      "options": ["Yes", "No"],
      "required": true,
      "answer": null,
    },
    {
      "id": 24,
      "question":
          "How motivated do you feel to make positive changes in your life?",
      "type": "rating_scale",
      "options": ["1", "2", "3", "4", "5"],
      "required": true,
      "answer": null,
    },
    {
      "id": 25,
      "question":
          "What is your primary goal for seeking mental health support?",
      "type": "multiple_choice",
      "options": [
        "Managing depression symptoms",
        "Improving relationships",
        "Reducing anxiety",
        "Better sleep and energy",
        "Overall life improvement"
      ],
      "required": true,
      "answer": null,
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onAnswerSelected(dynamic answer) {
    setState(() {
      _questions[_currentQuestionIndex]['answer'] = answer;
    });

    // Haptic feedback for answer selection
    HapticFeedback.selectionClick();
  }

  void _goToNextQuestion() {
    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
      });
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _showReview();
    }
  }

  void _goToPreviousQuestion() {
    if (_currentQuestionIndex > 0) {
      setState(() {
        _currentQuestionIndex--;
      });
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _showReview() {
    setState(() {
      _showReviewScreen = true;
    });
  }

  void _editQuestion(int questionIndex) {
    setState(() {
      _showReviewScreen = false;
      _currentQuestionIndex = questionIndex;
    });
    _pageController.animateToPage(
      questionIndex,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _skipQuestion() {
    if (!_questions[_currentQuestionIndex]['required']) {
      _goToNextQuestion();
    }
  }

  void _saveAndContinueLater() {
    // Save current progress locally
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Assessment progress saved. You can continue later.',
          style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
            color: AppTheme.lightTheme.colorScheme.onPrimary,
          ),
        ),
        backgroundColor: AppTheme.lightTheme.colorScheme.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  Future<void> _submitAssessment() async {
    setState(() {
      _isSubmitting = true;
    });

    // Simulate AI analysis processing
    await Future.delayed(const Duration(seconds: 3));

    setState(() {
      _isSubmitting = false;
      _showReviewScreen = false;
      _showCompletionScreen = true;
    });
  }

  void _navigateToDashboard() {
    Navigator.pushNamedAndRemoveUntil(
      context,
      '/patient-dashboard',
      (route) => false,
    );
  }

  bool get _canGoNext {
    return _questions[_currentQuestionIndex]['answer'] != null;
  }

  bool get _canSkip {
    return !_questions[_currentQuestionIndex]['required'];
  }

  double get _progress {
    return (_currentQuestionIndex + 1) / _questions.length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      body: _showCompletionScreen
          ? CompletionScreenWidget(
              onContinue: _navigateToDashboard,
            )
          : _showReviewScreen
              ? ReviewScreenWidget(
                  answers: _questions,
                  onSubmit: _submitAssessment,
                  onEditQuestion: _editQuestion,
                )
              : _isSubmitting
                  ? _buildSubmittingScreen()
                  : Column(
                      children: [
                        AssessmentHeaderWidget(
                          onSaveAndContinue: _saveAndContinueLater,
                          onSkip: _canSkip ? _skipQuestion : null,
                          canSkip: _canSkip,
                        ),
                        ProgressIndicatorWidget(
                          currentQuestion: _currentQuestionIndex + 1,
                          totalQuestions: _questions.length,
                          progress: _progress,
                        ),
                        Expanded(
                          child: PageView.builder(
                            controller: _pageController,
                            onPageChanged: (index) {
                              setState(() {
                                _currentQuestionIndex = index;
                              });
                            },
                            itemCount: _questions.length,
                            itemBuilder: (context, index) {
                              final question = _questions[index];
                              return Center(
                                child: QuestionCardWidget(
                                  questionText: question['question'],
                                  questionType: question['type'],
                                  options: (question['options'] as List)
                                      .cast<String>(),
                                  selectedAnswer: question['answer'],
                                  onAnswerSelected: _onAnswerSelected,
                                ),
                              );
                            },
                          ),
                        ),
                        NavigationButtonsWidget(
                          canGoBack: _currentQuestionIndex > 0,
                          canGoNext: _canGoNext,
                          onPrevious: _goToPreviousQuestion,
                          onNext: _goToNextQuestion,
                          isLastQuestion:
                              _currentQuestionIndex == _questions.length - 1,
                        ),
                        SizedBox(height: 2.h),
                      ],
                    ),
    );
  }

  Widget _buildSubmittingScreen() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      padding: EdgeInsets.all(5.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 20.w,
            height: 20.w,
            child: CircularProgressIndicator(
              strokeWidth: 4,
              valueColor: AlwaysStoppedAnimation<Color>(
                AppTheme.lightTheme.colorScheme.primary,
              ),
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            'Analyzing Your Responses',
            style: AppTheme.lightTheme.textTheme.headlineMedium?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 2.h),
          Text(
            'Our AI is processing your assessment to provide personalized insights and recommendations.',
            style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 4.h),
          Container(
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.colorScheme.primary
                  .withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                CustomIconWidget(
                  iconName: 'psychology',
                  color: AppTheme.lightTheme.colorScheme.primary,
                  size: 24,
                ),
                SizedBox(width: 3.w),
                Expanded(
                  child: Text(
                    'This process helps us understand your unique situation and create a personalized care plan.',
                    style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                      color: AppTheme.lightTheme.colorScheme.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
