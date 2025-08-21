import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/data_export_card.dart';
import './widgets/doctor_connection_card.dart';
import './widgets/face_diary_card.dart';
import './widgets/mood_analytics_card.dart';
import './widgets/settings_section.dart';
import './widgets/sleep_tracker_card.dart';
import './widgets/user_info_card.dart';

class ProfileDashboard extends StatefulWidget {
  const ProfileDashboard({super.key});

  @override
  State<ProfileDashboard> createState() => _ProfileDashboardState();
}

class _ProfileDashboardState extends State<ProfileDashboard> {
  int _currentIndex = 4; // Profile tab active

  // Mock user data
  final Map<String, dynamic> userData = {
    "name": "Sarah Johnson",
    "email": "sarah.johnson@email.com",
    "accountType": "Patient",
    "profileImage":
        "https://images.pexels.com/photos/415829/pexels-photo-415829.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
  };

  // Mock mood data
  final List<Map<String, dynamic>> moodData = [
    {"day": 0, "moodLevel": 2},
    {"day": 1, "moodLevel": 3},
    {"day": 2, "moodLevel": 2},
    {"day": 3, "moodLevel": 4},
    {"day": 4, "moodLevel": 3},
    {"day": 5, "moodLevel": 3},
    {"day": 6, "moodLevel": 4},
  ];

  // Mock sleep data
  final List<Map<String, dynamic>> sleepData = [
    {"hours": 7.5, "quality": 8, "deepSleep": 25, "remSleep": 20},
    {"hours": 6.2, "quality": 6, "deepSleep": 20, "remSleep": 18},
    {"hours": 8.1, "quality": 9, "deepSleep": 30, "remSleep": 22},
    {"hours": 7.0, "quality": 7, "deepSleep": 22, "remSleep": 19},
    {"hours": 6.8, "quality": 7, "deepSleep": 24, "remSleep": 21},
    {"hours": 7.8, "quality": 8, "deepSleep": 28, "remSleep": 23},
    {"hours": 8.5, "quality": 9, "deepSleep": 32, "remSleep": 25},
  ];

  // Mock face diary data
  final List<Map<String, dynamic>> faceDiaryData = [
    {
      "dominantEmotion": "happy",
      "consistencyScore": 85,
      "stressLevel": 3.2,
      "engagementScore": 7.8,
    },
    {
      "dominantEmotion": "neutral",
      "consistencyScore": 78,
      "stressLevel": 4.1,
      "engagementScore": 6.5,
    },
    {
      "dominantEmotion": "sad",
      "consistencyScore": 72,
      "stressLevel": 6.8,
      "engagementScore": 5.2,
    },
    {
      "dominantEmotion": "excited",
      "consistencyScore": 90,
      "stressLevel": 2.1,
      "engagementScore": 8.9,
    },
    {
      "dominantEmotion": "happy",
      "consistencyScore": 88,
      "stressLevel": 2.8,
      "engagementScore": 8.2,
    },
  ];

  // Mock doctor data (null means no connection)
  Map<String, dynamic>? doctorData = {
    "name": "Dr. Michael Chen",
    "specialization": "Psychiatrist",
    "doctorId": "MD-2024-7891",
    "connectionStatus": "connected",
    "profileImage":
        "https://images.pexels.com/photos/5327921/pexels-photo-5327921.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text('Profile Dashboard'),
        backgroundColor: AppTheme.lightTheme.appBarTheme.backgroundColor,
        foregroundColor: AppTheme.lightTheme.appBarTheme.foregroundColor,
        elevation: AppTheme.lightTheme.appBarTheme.elevation,
        actions: [
          IconButton(
            onPressed: () => _showDoctorIdModal(),
            icon: CustomIconWidget(
              iconName: 'medical_services',
              color: AppTheme.lightTheme.colorScheme.primary,
              size: 24,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              SizedBox(height: 1.h),
              UserInfoCard(
                userData: userData,
                onEditProfile: () => _showEditProfileModal(),
              ),
              MoodAnalyticsCard(moodData: moodData),
              SleepTrackerCard(sleepData: sleepData),
              FaceDiaryCard(faceDiaryData: faceDiaryData),
              DoctorConnectionCard(
                doctorData: doctorData,
                onManageConnection: () => _showDoctorConnectionModal(),
              ),
              DataExportCard(
                userData: userData,
                moodData: moodData,
                sleepData: sleepData,
              ),
              SettingsSection(
                onLogout: () => _handleLogout(),
              ),
              SizedBox(height: 2.h),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor:
            AppTheme.lightTheme.bottomNavigationBarTheme.backgroundColor,
        selectedItemColor:
            AppTheme.lightTheme.bottomNavigationBarTheme.selectedItemColor,
        unselectedItemColor:
            AppTheme.lightTheme.bottomNavigationBarTheme.unselectedItemColor,
        selectedLabelStyle:
            AppTheme.lightTheme.bottomNavigationBarTheme.selectedLabelStyle,
        unselectedLabelStyle:
            AppTheme.lightTheme.bottomNavigationBarTheme.unselectedLabelStyle,
        items: [
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: 'dashboard',
              color: _currentIndex == 0
                  ? AppTheme
                      .lightTheme.bottomNavigationBarTheme.selectedItemColor!
                  : AppTheme
                      .lightTheme.bottomNavigationBarTheme.unselectedItemColor!,
              size: 24,
            ),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: 'mood',
              color: _currentIndex == 1
                  ? AppTheme
                      .lightTheme.bottomNavigationBarTheme.selectedItemColor!
                  : AppTheme
                      .lightTheme.bottomNavigationBarTheme.unselectedItemColor!,
              size: 24,
            ),
            label: 'Mood',
          ),
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: 'videocam',
              color: _currentIndex == 2
                  ? AppTheme
                      .lightTheme.bottomNavigationBarTheme.selectedItemColor!
                  : AppTheme
                      .lightTheme.bottomNavigationBarTheme.unselectedItemColor!,
              size: 24,
            ),
            label: 'Video',
          ),
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: 'assessment',
              color: _currentIndex == 3
                  ? AppTheme
                      .lightTheme.bottomNavigationBarTheme.selectedItemColor!
                  : AppTheme
                      .lightTheme.bottomNavigationBarTheme.unselectedItemColor!,
              size: 24,
            ),
            label: 'Assessment',
          ),
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: 'person',
              color: _currentIndex == 4
                  ? AppTheme
                      .lightTheme.bottomNavigationBarTheme.selectedItemColor!
                  : AppTheme
                      .lightTheme.bottomNavigationBarTheme.unselectedItemColor!,
              size: 24,
            ),
            label: 'Profile',
          ),
        ],
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
          _navigateToScreen(index);
        },
      ),
    );
  }

  void _navigateToScreen(int index) {
    switch (index) {
      case 0:
        Navigator.pushNamed(context, '/patient-dashboard');
        break;
      case 1:
        Navigator.pushNamed(context, '/mood-tracking');
        break;
      case 2:
        Navigator.pushNamed(context, '/video-recording');
        break;
      case 3:
        Navigator.pushNamed(context, '/initial-assessment');
        break;
      case 4:
        // Already on profile dashboard
        break;
    }
  }

  void _showEditProfileModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: 70.h,
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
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
              SizedBox(height: 2.h),
              Text(
                'Edit Profile',
                style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 3.h),
              Center(
                child: Stack(
                  children: [
                    Container(
                      width: 25.w,
                      height: 25.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppTheme.lightTheme.colorScheme.primary,
                          width: 2,
                        ),
                      ),
                      child: ClipOval(
                        child: CustomImageWidget(
                          imageUrl: userData["profileImage"] as String,
                          width: 25.w,
                          height: 25.w,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: EdgeInsets.all(2.w),
                        decoration: BoxDecoration(
                          color: AppTheme.lightTheme.colorScheme.primary,
                          shape: BoxShape.circle,
                        ),
                        child: CustomIconWidget(
                          iconName: 'camera_alt',
                          color: AppTheme.lightTheme.colorScheme.onPrimary,
                          size: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 3.h),
              TextField(
                decoration: InputDecoration(
                  labelText: 'Full Name',
                  prefixIcon: CustomIconWidget(
                    iconName: 'person',
                    color: AppTheme.lightTheme.colorScheme.primary,
                    size: 20,
                  ),
                ),
                controller:
                    TextEditingController(text: userData["name"] as String),
              ),
              SizedBox(height: 2.h),
              TextField(
                decoration: InputDecoration(
                  labelText: 'Email',
                  prefixIcon: CustomIconWidget(
                    iconName: 'email',
                    color: AppTheme.lightTheme.colorScheme.primary,
                    size: 20,
                  ),
                ),
                controller:
                    TextEditingController(text: userData["email"] as String),
              ),
              SizedBox(height: 3.h),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text('Cancel'),
                    ),
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Profile updated successfully'),
                            backgroundColor:
                                AppTheme.lightTheme.colorScheme.secondary,
                          ),
                        );
                      },
                      child: Text('Save'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDoctorIdModal() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Doctor ID Management'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: 'Doctor ID',
                hintText: 'Enter doctor verification ID',
                prefixIcon: CustomIconWidget(
                  iconName: 'medical_services',
                  color: AppTheme.lightTheme.colorScheme.primary,
                  size: 20,
                ),
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              'Enter your healthcare provider\'s verification ID to establish a secure connection.',
              style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Doctor ID verification initiated'),
                  backgroundColor: AppTheme.lightTheme.colorScheme.secondary,
                ),
              );
            },
            child: Text('Verify'),
          ),
        ],
      ),
    );
  }

  void _showDoctorConnectionModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: 60.h,
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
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
              SizedBox(height: 2.h),
              Text(
                'Manage Doctor Connection',
                style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 3.h),
              if (doctorData != null) ...[
                ListTile(
                  leading: CustomIconWidget(
                    iconName: 'share',
                    color: AppTheme.lightTheme.colorScheme.primary,
                    size: 24,
                  ),
                  title: Text('Share Data'),
                  subtitle: Text('Allow doctor to view your health data'),
                  trailing: Switch(
                    value: true,
                    onChanged: (value) {},
                  ),
                ),
                ListTile(
                  leading: CustomIconWidget(
                    iconName: 'notifications',
                    color: AppTheme.lightTheme.colorScheme.primary,
                    size: 24,
                  ),
                  title: Text('Appointment Reminders'),
                  subtitle: Text('Receive notifications for appointments'),
                  trailing: Switch(
                    value: true,
                    onChanged: (value) {},
                  ),
                ),
                ListTile(
                  leading: CustomIconWidget(
                    iconName: 'message',
                    color: AppTheme.lightTheme.colorScheme.primary,
                    size: 24,
                  ),
                  title: Text('Direct Messaging'),
                  subtitle: Text('Enable secure messaging with doctor'),
                  trailing: Switch(
                    value: false,
                    onChanged: (value) {},
                  ),
                ),
                SizedBox(height: 2.h),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      setState(() {
                        doctorData = null;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Doctor connection removed'),
                          backgroundColor:
                              AppTheme.lightTheme.colorScheme.error,
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.lightTheme.colorScheme.error,
                      side: BorderSide(
                        color: AppTheme.lightTheme.colorScheme.error,
                      ),
                    ),
                    child: Text('Disconnect Doctor'),
                  ),
                ),
              ] else ...[
                TextField(
                  decoration: InputDecoration(
                    labelText: 'Doctor ID',
                    hintText: 'Enter doctor verification ID',
                    prefixIcon: CustomIconWidget(
                      iconName: 'medical_services',
                      color: AppTheme.lightTheme.colorScheme.primary,
                      size: 20,
                    ),
                  ),
                ),
                SizedBox(height: 2.h),
                TextField(
                  decoration: InputDecoration(
                    labelText: 'Access Code',
                    hintText: 'Enter provided access code',
                    prefixIcon: CustomIconWidget(
                      iconName: 'key',
                      color: AppTheme.lightTheme.colorScheme.primary,
                      size: 20,
                    ),
                  ),
                ),
                SizedBox(height: 3.h),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Connection request sent to doctor'),
                          backgroundColor:
                              AppTheme.lightTheme.colorScheme.secondary,
                        ),
                      );
                    },
                    child: Text('Send Connection Request'),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  void _handleLogout() {
    // Navigate to login or show confirmation
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Logged out successfully'),
        backgroundColor: AppTheme.lightTheme.colorScheme.secondary,
      ),
    );
    // In a real app, this would navigate to login screen
    // Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
  }
}
