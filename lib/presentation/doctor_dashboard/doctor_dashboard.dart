import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/alert_badge_widget.dart';
import './widgets/navigation_drawer_widget.dart';
import './widgets/patient_card_widget.dart';
import './widgets/patient_detail_view_widget.dart';

class DoctorDashboard extends StatefulWidget {
  const DoctorDashboard({Key? key}) : super(key: key);

  @override
  State<DoctorDashboard> createState() => _DoctorDashboardState();
}

class _DoctorDashboardState extends State<DoctorDashboard> {
  final TextEditingController _searchController = TextEditingController();
  Map<String, dynamic>? _selectedPatient;
  List<Map<String, dynamic>> _filteredPatients = [];
  String _searchQuery = '';

  // Mock patient data
  final List<Map<String, dynamic>> _allPatients = [
    {
      "id": "P001",
      "name": "Emma Thompson",
      "lastActivity": "2 hours ago",
      "moodTrend": "happy",
      "hasAlert": false,
      "alertType": "",
      "alertMessage": "",
      "alertPriority": 0,
      "age": 28,
      "diagnosis": "Mild Depression",
      "joinDate": "2025-01-15",
    },
    {
      "id": "P002",
      "name": "Michael Rodriguez",
      "lastActivity": "5 hours ago",
      "moodTrend": "sad",
      "hasAlert": true,
      "alertType": "mood",
      "alertMessage": "Declining mood pattern",
      "alertPriority": 1,
      "age": 34,
      "diagnosis": "Major Depression",
      "joinDate": "2025-02-03",
    },
    {
      "id": "P003",
      "name": "Sarah Chen",
      "lastActivity": "1 day ago",
      "moodTrend": "normal",
      "hasAlert": false,
      "alertType": "",
      "alertMessage": "",
      "alertPriority": 0,
      "age": 25,
      "diagnosis": "Anxiety with Depression",
      "joinDate": "2025-01-28",
    },
    {
      "id": "P004",
      "name": "David Wilson",
      "lastActivity": "3 hours ago",
      "moodTrend": "excited",
      "hasAlert": true,
      "alertType": "sleep",
      "alertMessage": "Poor sleep quality",
      "alertPriority": 2,
      "age": 42,
      "diagnosis": "Bipolar Disorder",
      "joinDate": "2025-01-10",
    },
    {
      "id": "P005",
      "name": "Lisa Anderson",
      "lastActivity": "6 hours ago",
      "moodTrend": "normal",
      "hasAlert": true,
      "alertType": "task",
      "alertMessage": "Missed video recordings",
      "alertPriority": 2,
      "age": 31,
      "diagnosis": "Moderate Depression",
      "joinDate": "2025-02-12",
    },
    {
      "id": "P006",
      "name": "James Parker",
      "lastActivity": "4 hours ago",
      "moodTrend": "happy",
      "hasAlert": false,
      "alertType": "",
      "alertMessage": "",
      "alertPriority": 0,
      "age": 29,
      "diagnosis": "Mild Anxiety",
      "joinDate": "2025-02-20",
    },
    {
      "id": "P007",
      "name": "Maria Garcia",
      "lastActivity": "8 hours ago",
      "moodTrend": "sad",
      "hasAlert": true,
      "alertType": "general",
      "alertMessage": "Requires attention",
      "alertPriority": 1,
      "age": 38,
      "diagnosis": "Severe Depression",
      "joinDate": "2025-01-05",
    },
    {
      "id": "P008",
      "name": "Robert Kim",
      "lastActivity": "12 hours ago",
      "moodTrend": "normal",
      "hasAlert": false,
      "alertType": "",
      "alertMessage": "",
      "alertPriority": 0,
      "age": 26,
      "diagnosis": "Adjustment Disorder",
      "joinDate": "2025-02-18",
    },
  ];

  @override
  void initState() {
    super.initState();
    _filteredPatients = List.from(_allPatients);
    // Auto-select first patient with alert or first patient
    _selectedPatient = _allPatients.firstWhere(
      (patient) => patient['hasAlert'] == true,
      orElse: () => _allPatients.isNotEmpty ? _allPatients.first : {},
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterPatients(String query) {
    setState(() {
      _searchQuery = query;
      if (query.isEmpty) {
        _filteredPatients = List.from(_allPatients);
      } else {
        _filteredPatients = _allPatients.where((patient) {
          final name = (patient['name'] ?? '').toLowerCase();
          final id = (patient['id'] ?? '').toLowerCase();
          final searchLower = query.toLowerCase();
          return name.contains(searchLower) || id.contains(searchLower);
        }).toList();
      }
    });
  }

  void _selectPatient(Map<String, dynamic> patient) {
    setState(() {
      _selectedPatient = patient;
    });
    // Close drawer on mobile
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    }
  }

  List<Map<String, dynamic>> _getAlertsForPatient(
      Map<String, dynamic> patient) {
    List<Map<String, dynamic>> alerts = [];
    if (patient['hasAlert'] == true) {
      alerts.add({
        'type': patient['alertType'] ?? 'general',
        'message': patient['alertMessage'] ?? 'Requires attention',
        'priority': patient['alertPriority'] ?? 3,
      });
    }
    return alerts;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Doctor Dashboard',
          style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, '/profile-dashboard');
            },
            icon: CustomIconWidget(
              iconName: 'account_circle',
              color: AppTheme.lightTheme.colorScheme.primary,
              size: 6.w,
            ),
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              switch (value) {
                case 'patient_dashboard':
                  Navigator.pushNamed(context, '/patient-dashboard');
                  break;
                case 'mood_tracking':
                  Navigator.pushNamed(context, '/mood-tracking');
                  break;
                case 'video_recording':
                  Navigator.pushNamed(context, '/video-recording');
                  break;
                case 'initial_assessment':
                  Navigator.pushNamed(context, '/initial-assessment');
                  break;
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'patient_dashboard',
                child: Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'dashboard',
                      color: AppTheme.lightTheme.colorScheme.onSurface,
                      size: 5.w,
                    ),
                    SizedBox(width: 3.w),
                    Text('Patient Dashboard'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'mood_tracking',
                child: Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'mood',
                      color: AppTheme.lightTheme.colorScheme.onSurface,
                      size: 5.w,
                    ),
                    SizedBox(width: 3.w),
                    Text('Mood Tracking'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'video_recording',
                child: Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'videocam',
                      color: AppTheme.lightTheme.colorScheme.onSurface,
                      size: 5.w,
                    ),
                    SizedBox(width: 3.w),
                    Text('Video Recording'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'initial_assessment',
                child: Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'assignment',
                      color: AppTheme.lightTheme.colorScheme.onSurface,
                      size: 5.w,
                    ),
                    SizedBox(width: 3.w),
                    Text('Initial Assessment'),
                  ],
                ),
              ),
            ],
            icon: CustomIconWidget(
              iconName: 'more_vert',
              color: AppTheme.lightTheme.colorScheme.onSurface,
              size: 6.w,
            ),
          ),
          SizedBox(width: 2.w),
        ],
      ),
      drawer: NavigationDrawerWidget(
        patients: _filteredPatients,
        selectedPatient: _selectedPatient,
        onPatientSelected: _selectPatient,
        searchController: _searchController,
        onSearchChanged: _filterPatients,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Use drawer pattern for mobile, split view for larger screens
          if (constraints.maxWidth < 800) {
            return _buildMobileLayout();
          } else {
            return _buildTabletLayout();
          }
        },
      ),
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      children: [
        if (_selectedPatient != null) ...[
          _buildPatientOverviewHeader(),
          Expanded(
            child: PatientDetailViewWidget(patient: _selectedPatient!),
          ),
        ] else
          Expanded(
            child: _buildEmptyState(),
          ),
      ],
    );
  }

  Widget _buildTabletLayout() {
    return Row(
      children: [
        // Patient list sidebar
        Container(
          width: 35.w,
          decoration: BoxDecoration(
            border: Border(
              right: BorderSide(
                color: AppTheme.lightTheme.colorScheme.outline
                    .withValues(alpha: 0.2),
                width: 1,
              ),
            ),
          ),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(4.w),
                child: TextField(
                  controller: _searchController,
                  onChanged: _filterPatients,
                  decoration: InputDecoration(
                    hintText: 'Search patients...',
                    prefixIcon: Padding(
                      padding: EdgeInsets.all(3.w),
                      child: CustomIconWidget(
                        iconName: 'search',
                        color: AppTheme.lightTheme.colorScheme.onSurface
                            .withValues(alpha: 0.6),
                        size: 5.w,
                      ),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: AppTheme.lightTheme.colorScheme.surface,
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: _filteredPatients.length,
                  itemBuilder: (context, index) {
                    final patient = _filteredPatients[index];
                    return PatientCardWidget(
                      patient: patient,
                      onTap: () => _selectPatient(patient),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        // Main content area
        Expanded(
          child: _selectedPatient != null
              ? PatientDetailViewWidget(patient: _selectedPatient!)
              : _buildEmptyState(),
        ),
      ],
    );
  }

  Widget _buildPatientOverviewHeader() {
    if (_selectedPatient == null) return SizedBox.shrink();

    final alerts = _getAlertsForPatient(_selectedPatient!);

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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 6.w,
                backgroundColor: AppTheme.lightTheme.colorScheme.primary
                    .withValues(alpha: 0.1),
                child: CustomIconWidget(
                  iconName: 'person',
                  color: AppTheme.lightTheme.colorScheme.primary,
                  size: 6.w,
                ),
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _selectedPatient!['name'] ?? 'Unknown Patient',
                      style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'ID: ${_selectedPatient!['id'] ?? 'N/A'}',
                      style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.onSurface
                            .withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                decoration: BoxDecoration(
                  color:
                      _getMoodColor(_selectedPatient!['moodTrend'] ?? 'normal')
                          .withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomIconWidget(
                      iconName: _getMoodIcon(
                          _selectedPatient!['moodTrend'] ?? 'normal'),
                      color: _getMoodColor(
                          _selectedPatient!['moodTrend'] ?? 'normal'),
                      size: 4.w,
                    ),
                    SizedBox(width: 1.w),
                    Text(
                      (_selectedPatient!['moodTrend'] ?? 'normal')
                          .toUpperCase(),
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: _getMoodColor(
                            _selectedPatient!['moodTrend'] ?? 'normal'),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (alerts.isNotEmpty) ...[
            SizedBox(height: 2.h),
            Wrap(
              spacing: 2.w,
              runSpacing: 1.h,
              children: alerts
                  .map((alert) => AlertBadgeWidget(
                        alertType: alert['type'],
                        message: alert['message'],
                        priority: alert['priority'],
                      ))
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomIconWidget(
            iconName: 'people_outline',
            color: AppTheme.lightTheme.colorScheme.onSurface
                .withValues(alpha: 0.4),
            size: 20.w,
          ),
          SizedBox(height: 3.h),
          Text(
            'Select a Patient',
            style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurface
                  .withValues(alpha: 0.6),
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            'Choose a patient from the list to view their detailed information and progress.',
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurface
                  .withValues(alpha: 0.5),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 4.h),
          ElevatedButton.icon(
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
            icon: CustomIconWidget(
              iconName: 'list',
              color: Colors.white,
              size: 5.w,
            ),
            label: Text('View Patient List'),
          ),
        ],
      ),
    );
  }

  String _getMoodIcon(String mood) {
    switch (mood.toLowerCase()) {
      case 'happy':
      case 'excited':
        return 'sentiment_very_satisfied';
      case 'sad':
        return 'sentiment_very_dissatisfied';
      case 'normal':
      case 'stable':
        return 'sentiment_neutral';
      default:
        return 'sentiment_neutral';
    }
  }

  Color _getMoodColor(String mood) {
    switch (mood.toLowerCase()) {
      case 'happy':
      case 'excited':
        return AppTheme.successLight;
      case 'sad':
        return AppTheme.errorLight;
      case 'normal':
      case 'stable':
        return AppTheme.warningLight;
      default:
        return AppTheme.lightTheme.colorScheme.onSurface.withValues(alpha: 0.6);
    }
  }
}
