import 'dart:async';

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';

import '../../core/app_export.dart';
import '../../theme/app_theme.dart';
import './widgets/camera_preview_widget.dart';
import './widgets/recording_controls_widget.dart';
import './widgets/recording_header_widget.dart';
import './widgets/video_preview_widget.dart';

class VideoRecording extends StatefulWidget {
  const VideoRecording({super.key});

  @override
  State<VideoRecording> createState() => _VideoRecordingState();
}

class _VideoRecordingState extends State<VideoRecording>
    with WidgetsBindingObserver {
  // Camera and recording variables
  CameraController? _cameraController;
  List<CameraDescription> _cameras = [];
  bool _isCameraInitialized = false;

  // Recording state
  bool _isRecording = false;
  bool _isProcessing = false;
  bool _isSaving = false;
  int _recordingDuration = 0;
  Timer? _recordingTimer;
  String? _videoPath;
  String? _audioPath;

  // Face detection state
  bool _isFaceDetected = false;
  String _faceDetectionStatus = 'detecting';
  Timer? _faceDetectionTimer;

  // Audio recording
  final AudioRecorder _audioRecorder = AudioRecorder();
  bool _hasAudioPermission = false;

  // UI state
  bool _showPreview = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initializeCamera();
    _requestPermissions();
    _startFaceDetectionSimulation();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _recordingTimer?.cancel();
    _faceDetectionTimer?.cancel();
    _cameraController?.dispose();
    _audioRecorder.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final CameraController? cameraController = _cameraController;
    if (cameraController == null || !cameraController.value.isInitialized) {
      return;
    }

    if (state == AppLifecycleState.inactive) {
      cameraController.dispose();
    } else if (state == AppLifecycleState.resumed) {
      _initializeCamera();
    }
  }

  Future<void> _requestPermissions() async {
    if (kIsWeb) {
      _hasAudioPermission = true;
      return;
    }

    final cameraStatus = await Permission.camera.request();
    final microphoneStatus = await Permission.microphone.request();

    setState(() {
      _hasAudioPermission = microphoneStatus.isGranted;
    });

    if (!cameraStatus.isGranted) {
      _showPermissionDialog('Camera access is required for video recording.');
    }
    if (!microphoneStatus.isGranted) {
      _showPermissionDialog(
          'Microphone access is required for audio recording.');
    }
  }

  void _showPermissionDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Permission Required'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              openAppSettings();
            },
            child: Text('Settings'),
          ),
        ],
      ),
    );
  }

  Future<void> _initializeCamera() async {
    try {
      _cameras = await availableCameras();
      if (_cameras.isEmpty) return;

      final camera = kIsWeb
          ? _cameras.firstWhere(
              (c) => c.lensDirection == CameraLensDirection.front,
              orElse: () => _cameras.first,
            )
          : _cameras.firstWhere(
              (c) => c.lensDirection == CameraLensDirection.front,
              orElse: () => _cameras.first,
            );

      _cameraController = CameraController(
        camera,
        kIsWeb ? ResolutionPreset.medium : ResolutionPreset.high,
        enableAudio: true,
      );

      await _cameraController!.initialize();

      if (!kIsWeb) {
        try {
          await _cameraController!.setFocusMode(FocusMode.auto);
        } catch (e) {
          // Focus mode not supported, continue without it
        }
      }

      if (mounted) {
        setState(() {
          _isCameraInitialized = true;
        });
      }
    } catch (e) {
      debugPrint('Error initializing camera: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to initialize camera'),
            backgroundColor: AppTheme.errorLight,
          ),
        );
      }
    }
  }

  void _startFaceDetectionSimulation() {
    _faceDetectionTimer = Timer.periodic(Duration(seconds: 2), (timer) {
      if (!_isRecording) return;

      final statuses = ['good', 'suboptimal', 'not_detected', 'good'];
      final randomStatus = statuses[DateTime.now().second % statuses.length];

      if (mounted) {
        setState(() {
          _faceDetectionStatus = randomStatus;
          _isFaceDetected = randomStatus != 'not_detected';
        });
      }
    });
  }

  Future<void> _startRecording() async {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      return;
    }

    try {
      setState(() {
        _isProcessing = true;
      });

      // Lock orientation to portrait
      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
      ]);

      // Start video recording
      await _cameraController!.startVideoRecording();

      // Start audio recording if permission granted
      if (_hasAudioPermission) {
        try {
          if (kIsWeb) {
            await _audioRecorder.start(
              const RecordConfig(encoder: AudioEncoder.wav),
              path: 'audio_recording.wav',
            );
          } else {
            await _audioRecorder.start(
              const RecordConfig(),
              path: 'audio_recording',
            );
          }
        } catch (e) {
          debugPrint('Error starting audio recording: $e');
        }
      }

      setState(() {
        _isRecording = true;
        _isProcessing = false;
        _recordingDuration = 0;
      });

      // Start recording timer
      _recordingTimer = Timer.periodic(Duration(seconds: 1), (timer) {
        if (mounted) {
          setState(() {
            _recordingDuration++;
          });

          // Auto-stop at 30 seconds
          if (_recordingDuration >= 30) {
            _stopRecording();
          }
        }
      });
    } catch (e) {
      debugPrint('Error starting recording: $e');
      setState(() {
        _isProcessing = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to start recording'),
            backgroundColor: AppTheme.errorLight,
          ),
        );
      }
    }
  }

  Future<void> _stopRecording() async {
    if (!_isRecording) return;

    try {
      setState(() {
        _isProcessing = true;
      });

      _recordingTimer?.cancel();

      // Stop video recording
      final XFile videoFile = await _cameraController!.stopVideoRecording();
      _videoPath = videoFile.path;

      // Stop audio recording
      if (_hasAudioPermission) {
        try {
          _audioPath = await _audioRecorder.stop();
        } catch (e) {
          debugPrint('Error stopping audio recording: $e');
        }
      }

      // Reset orientation
      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);

      setState(() {
        _isRecording = false;
        _isProcessing = false;
        _showPreview = true;
      });
    } catch (e) {
      debugPrint('Error stopping recording: $e');
      setState(() {
        _isRecording = false;
        _isProcessing = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to stop recording'),
            backgroundColor: AppTheme.errorLight,
          ),
        );
      }
    }
  }

  void _retakeVideo() {
    setState(() {
      _showPreview = false;
      _videoPath = null;
      _audioPath = null;
      _recordingDuration = 0;
    });
  }

  Future<void> _saveAndAnalyze() async {
    if (_videoPath == null) return;

    setState(() {
      _isSaving = true;
    });

    try {
      // Simulate AI analysis processing
      await Future.delayed(Duration(seconds: 3));

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Video saved and analysis started'),
            backgroundColor: AppTheme.successLight,
          ),
        );

        // Navigate back to patient dashboard
        Navigator.pushReplacementNamed(context, '/patient-dashboard');
      }
    } catch (e) {
      debugPrint('Error saving video: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to save video'),
            backgroundColor: AppTheme.errorLight,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  void _closeRecording() {
    if (_isRecording) {
      _stopRecording();
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: _showPreview
          ? VideoPreviewWidget(
              videoPath: _videoPath,
              onRetake: _retakeVideo,
              onSave: _saveAndAnalyze,
              isSaving: _isSaving,
            )
          : Stack(
              children: [
                // Camera preview
                CameraPreviewWidget(
                  cameraController: _cameraController,
                  isRecording: _isRecording,
                  isFaceDetected: _isFaceDetected,
                  faceDetectionStatus: _faceDetectionStatus,
                ),

                // Header with close button and timer
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: RecordingHeaderWidget(
                    onClosePressed: _closeRecording,
                    recordingDuration: _recordingDuration,
                    isRecording: _isRecording,
                  ),
                ),

                // Bottom controls
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: RecordingControlsWidget(
                    isRecording: _isRecording,
                    recordingDuration: _recordingDuration,
                    onRecordPressed: _startRecording,
                    onStopPressed: _stopRecording,
                    isProcessing: _isProcessing,
                  ),
                ),
              ],
            ),
    );
  }
}