import 'package:flutter/material.dart';
import '../presentation/video_recording/video_recording.dart';
import '../presentation/mood_tracking/mood_tracking.dart';
import '../presentation/initial_assessment/initial_assessment.dart';
import '../presentation/patient_dashboard/patient_dashboard.dart';
import '../presentation/profile_dashboard/profile_dashboard.dart';
import '../presentation/doctor_dashboard/doctor_dashboard.dart';

class AppRoutes {
  // TODO: Add your routes here
  static const String initial = '/';
  static const String videoRecording = '/video-recording';
  static const String moodTracking = '/mood-tracking';
  static const String initialAssessment = '/initial-assessment';
  static const String patientDashboard = '/patient-dashboard';
  static const String profileDashboard = '/profile-dashboard';
  static const String doctorDashboard = '/doctor-dashboard';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => PatientDashboard(),
    videoRecording: (context) => VideoRecording(),
    moodTracking: (context) => MoodTracking(),
    initialAssessment: (context) => InitialAssessment(),
    patientDashboard: (context) => PatientDashboard(),
    profileDashboard: (context) => ProfileDashboard(),
    doctorDashboard: (context) => DoctorDashboard(),
    // TODO: Add your other routes here
  };
}
