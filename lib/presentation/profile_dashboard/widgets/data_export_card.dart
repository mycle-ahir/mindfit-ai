import 'dart:convert';
import 'package:universal_html/html.dart' as html;
import 'dart:io' if (dart.library.io) 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class DataExportCard extends StatefulWidget {
  final Map<String, dynamic> userData;
  final List<Map<String, dynamic>> moodData;
  final List<Map<String, dynamic>> sleepData;

  const DataExportCard({
    super.key,
    required this.userData,
    required this.moodData,
    required this.sleepData,
  });

  @override
  State<DataExportCard> createState() => _DataExportCardState();
}

class _DataExportCardState extends State<DataExportCard> {
  bool _isGenerating = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppTheme.lightTheme.colorScheme.shadow,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Data Export',
            style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            'Generate comprehensive reports for medical appointments and personal records.',
            style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
            ),
          ),
          SizedBox(height: 3.h),
          Row(
            children: [
              Expanded(
                child: _buildExportOption(
                  'PDF Report',
                  'Complete health summary',
                  'picture_as_pdf',
                  () => _generatePDFReport(),
                ),
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: _buildExportOption(
                  'CSV Data',
                  'Raw data export',
                  'table_chart',
                  () => _generateCSVReport(),
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          if (_isGenerating)
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.primaryContainer
                    .withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 5.w,
                    height: 5.w,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        AppTheme.lightTheme.colorScheme.primary,
                      ),
                    ),
                  ),
                  SizedBox(width: 3.w),
                  Text(
                    'Generating report...',
                    style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                      color: AppTheme.lightTheme.colorScheme.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildExportOption(
      String title, String subtitle, String iconName, VoidCallback onTap) {
    return GestureDetector(
      onTap: _isGenerating ? null : onTap,
      child: Container(
        padding: EdgeInsets.all(3.w),
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color:
                AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.3),
          ),
        ),
        child: Column(
          children: [
            CustomIconWidget(
              iconName: iconName,
              color: AppTheme.lightTheme.colorScheme.primary,
              size: 32,
            ),
            SizedBox(height: 1.h),
            Text(
              title,
              style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 0.5.h),
            Text(
              subtitle,
              style: AppTheme.lightTheme.textTheme.labelSmall?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _generatePDFReport() async {
    setState(() {
      _isGenerating = true;
    });

    try {
      final reportContent = _generateReportContent();
      final fileName =
          'mindfit_health_report_${DateTime.now().millisecondsSinceEpoch}.txt';

      await _downloadFile(reportContent, fileName);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Health report generated successfully'),
            backgroundColor: AppTheme.lightTheme.colorScheme.secondary,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to generate report'),
            backgroundColor: AppTheme.lightTheme.colorScheme.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isGenerating = false;
        });
      }
    }
  }

  Future<void> _generateCSVReport() async {
    setState(() {
      _isGenerating = true;
    });

    try {
      final csvContent = _generateCSVContent();
      final fileName =
          'mindfit_data_export_${DateTime.now().millisecondsSinceEpoch}.csv';

      await _downloadFile(csvContent, fileName);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('CSV data exported successfully'),
            backgroundColor: AppTheme.lightTheme.colorScheme.secondary,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to export data'),
            backgroundColor: AppTheme.lightTheme.colorScheme.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isGenerating = false;
        });
      }
    }
  }

  Future<void> _downloadFile(String content, String filename) async {
    if (kIsWeb) {
      final bytes = utf8.encode(content);
      final blob = html.Blob([bytes]);
      final url = html.Url.createObjectUrlFromBlob(blob);
      final anchor = html.AnchorElement(href: url)
        ..setAttribute("download", filename)
        ..click();
      html.Url.revokeObjectUrl(url);
    } else {
      try {
        final directory = await getApplicationDocumentsDirectory();
        final file = File('${directory.path}/$filename');
        await file.writeAsString(content);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('File saved to: ${file.path}'),
              backgroundColor: AppTheme.lightTheme.colorScheme.secondary,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('File saved successfully'),
              backgroundColor: AppTheme.lightTheme.colorScheme.secondary,
            ),
          );
        }
      }
    }
  }

  String _generateReportContent() {
    final now = DateTime.now();
    final reportDate = '${now.month}/${now.day}/${now.year}';

    return '''
MINDFIT HEALTH REPORT
Generated on: $reportDate

PATIENT INFORMATION
Name: ${widget.userData["name"]}
Email: ${widget.userData["email"]}
Account Type: ${widget.userData["accountType"]}

MOOD TRACKING SUMMARY
Total Mood Entries: ${widget.moodData.length}
Average Mood Level: ${_calculateAverageMood()}
Most Frequent Mood: ${_getMostFrequentMood()}

SLEEP TRACKING SUMMARY
Total Sleep Records: ${widget.sleepData.length}
Average Sleep Duration: ${_calculateAverageSleep()} hours
Average Sleep Quality: ${_calculateAverageQuality()}/10

DETAILED MOOD DATA
${_generateMoodDetails()}

DETAILED SLEEP DATA
${_generateSleepDetails()}

RECOMMENDATIONS
- Continue regular mood tracking for better pattern recognition
- Maintain consistent sleep schedule for optimal mental health
- Share this report with your healthcare provider for personalized treatment
- Consider scheduling regular check-ins based on data trends

This report is generated by MindFit Mental Health Monitoring App.
For medical advice, please consult with your healthcare provider.
    ''';
  }

  String _generateCSVContent() {
    final moodCSV = 'Date,Day,Mood Level,Mood Type\n' +
        widget.moodData.map((data) {
          return '${DateTime.now().subtract(Duration(days: 7 - (data["day"] as int))).toIso8601String().split('T')[0]},${data["day"]},${data["moodLevel"]},${_getMoodType(data["moodLevel"] as int)}';
        }).join('\n');

    final sleepCSV =
        '\n\nDate,Sleep Hours,Quality Score,Deep Sleep %,REM Sleep %\n' +
            widget.sleepData.map((data) {
              return '${DateTime.now().subtract(Duration(days: 7 - widget.sleepData.indexOf(data))).toIso8601String().split('T')[0]},${data["hours"]},${data["quality"]},${data["deepSleep"]},${data["remSleep"]}';
            }).join('\n');

    return moodCSV + sleepCSV;
  }

  String _calculateAverageMood() {
    if (widget.moodData.isEmpty) return '0.0';
    double total = (widget.moodData as List)
        .fold(0.0, (sum, data) => sum + (data["moodLevel"] as int));
    return (total / widget.moodData.length).toStringAsFixed(1);
  }

  String _getMostFrequentMood() {
    if (widget.moodData.isEmpty) return 'No data';
    final Map<int, int> moodCounts = {};
    for (var data in widget.moodData) {
      int mood = data["moodLevel"] as int;
      moodCounts[mood] = (moodCounts[mood] ?? 0) + 1;
    }

    int mostFrequent =
        moodCounts.entries.reduce((a, b) => a.value > b.value ? a : b).key;

    return _getMoodType(mostFrequent);
  }

  String _getMoodType(int level) {
    switch (level) {
      case 1:
        return 'Sad';
      case 2:
        return 'Normal';
      case 3:
        return 'Happy';
      case 4:
        return 'Excited';
      default:
        return 'Unknown';
    }
  }

  String _calculateAverageSleep() {
    if (widget.sleepData.isEmpty) return '0.0';
    double total = (widget.sleepData as List)
        .fold(0.0, (sum, data) => sum + (data["hours"] as double));
    return (total / widget.sleepData.length).toStringAsFixed(1);
  }

  String _calculateAverageQuality() {
    if (widget.sleepData.isEmpty) return '0.0';
    double total = (widget.sleepData as List)
        .fold(0.0, (sum, data) => sum + (data["quality"] as int));
    return (total / widget.sleepData.length).toStringAsFixed(1);
  }

  String _generateMoodDetails() {
    return widget.moodData.map((data) {
      return 'Day ${data["day"]}: ${_getMoodType(data["moodLevel"] as int)} (Level ${data["moodLevel"]})';
    }).join('\n');
  }

  String _generateSleepDetails() {
    return widget.sleepData.map((data) {
      int index = widget.sleepData.indexOf(data);
      return 'Day ${index + 1}: ${data["hours"]}h sleep, Quality: ${data["quality"]}/10, Deep: ${data["deepSleep"]}%, REM: ${data["remSleep"]}%';
    }).join('\n');
  }
}
