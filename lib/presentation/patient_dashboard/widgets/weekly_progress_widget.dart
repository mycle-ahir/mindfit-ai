import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class WeeklyProgressWidget extends StatefulWidget {
  final Map<String, dynamic> progressData;
  final VoidCallback onViewDetails;

  const WeeklyProgressWidget({
    super.key,
    required this.progressData,
    required this.onViewDetails,
  });

  @override
  State<WeeklyProgressWidget> createState() => _WeeklyProgressWidgetState();
}

class _WeeklyProgressWidgetState extends State<WeeklyProgressWidget>
    with TickerProviderStateMixin {
  late TabController _tabController;
  int _selectedPeriod = 0; // 0: Daily, 1: Weekly, 2: Monthly

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        setState(() {
          _selectedPeriod = _tabController.index;
        });
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<double> _getCurrentData() {
    switch (_selectedPeriod) {
      case 0:
        return (widget.progressData['daily'] as List).cast<double>();
      case 1:
        return (widget.progressData['weekly'] as List).cast<double>();
      case 2:
        return (widget.progressData['monthly'] as List).cast<double>();
      default:
        return (widget.progressData['weekly'] as List).cast<double>();
    }
  }

  List<String> _getCurrentLabels() {
    switch (_selectedPeriod) {
      case 0:
        return ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
      case 1:
        return ['W1', 'W2', 'W3', 'W4'];
      case 2:
        return ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'];
      default:
        return ['W1', 'W2', 'W3', 'W4'];
    }
  }

  String _getPeriodTitle() {
    switch (_selectedPeriod) {
      case 0:
        return 'Daily Progress';
      case 1:
        return 'Weekly Progress';
      case 2:
        return 'Monthly Progress';
      default:
        return 'Weekly Progress';
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentData = _getCurrentData();
    final labels = _getCurrentLabels();
    final averageScore = currentData.isNotEmpty
        ? currentData.reduce((a, b) => a + b) / currentData.length
        : 0.0;

    return Card(
        margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
        child: Padding(
            padding: EdgeInsets.all(4.w),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Expanded(
                    child: Text(_getPeriodTitle(),
                        style: AppTheme.lightTheme.textTheme.titleMedium
                            ?.copyWith(
                                fontWeight: FontWeight.w600,
                                color:
                                    AppTheme.lightTheme.colorScheme.onSurface),
                        overflow: TextOverflow.ellipsis)),
                TextButton(
                    onPressed: widget.onViewDetails,
                    child: Text('View Details',
                        style: AppTheme.lightTheme.textTheme.labelMedium
                            ?.copyWith(
                                color: AppTheme.lightTheme.colorScheme.primary,
                                fontWeight: FontWeight.w500))),
              ]),
              SizedBox(height: 2.h),
              Container(
                  height: 5.h,
                  decoration: BoxDecoration(
                      color: AppTheme.lightTheme.colorScheme.surface
                          .withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(8)),
                  child: TabBar(
                      controller: _tabController,
                      indicator: BoxDecoration(
                          color: AppTheme.lightTheme.colorScheme.primary,
                          borderRadius: BorderRadius.circular(8)),
                      labelColor: AppTheme.lightTheme.colorScheme.onPrimary,
                      unselectedLabelColor:
                          AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                      labelStyle: AppTheme.lightTheme.textTheme.labelMedium
                          ?.copyWith(fontWeight: FontWeight.w600),
                      unselectedLabelStyle: AppTheme
                          .lightTheme.textTheme.labelMedium
                          ?.copyWith(fontWeight: FontWeight.w400),
                      tabs: [
                        Tab(text: 'Daily'),
                        Tab(text: 'Weekly'),
                        Tab(text: 'Monthly'),
                      ])),
              SizedBox(height: 3.h),
              Row(children: [
                Expanded(
                    child: Container(
                        padding: EdgeInsets.all(3.w),
                        decoration: BoxDecoration(
                            color: AppTheme.lightTheme.colorScheme.primary
                                .withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12)),
                        child: Column(children: [
                          Text('Average Score',
                              style: AppTheme.lightTheme.textTheme.labelMedium
                                  ?.copyWith(
                                      color: AppTheme.lightTheme.colorScheme
                                          .onSurfaceVariant)),
                          SizedBox(height: 0.5.h),
                          Text('${averageScore.toInt()}%',
                              style: AppTheme.lightTheme.textTheme.headlineSmall
                                  ?.copyWith(
                                      color: AppTheme
                                          .lightTheme.colorScheme.primary,
                                      fontWeight: FontWeight.w700)),
                        ]))),
                SizedBox(width: 3.w),
                Expanded(
                    child: Container(
                        padding: EdgeInsets.all(3.w),
                        decoration: BoxDecoration(
                            color: AppTheme.lightTheme.colorScheme.secondary
                                .withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12)),
                        child: Column(children: [
                          Text('Trend',
                              style: AppTheme.lightTheme.textTheme.labelMedium
                                  ?.copyWith(
                                      color: AppTheme.lightTheme.colorScheme
                                          .onSurfaceVariant)),
                          SizedBox(height: 0.5.h),
                          Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CustomIconWidget(
                                    iconName: currentData.length >= 2 &&
                                            currentData.last > currentData.first
                                        ? 'trending_up'
                                        : currentData.length >= 2 &&
                                                currentData.last <
                                                    currentData.first
                                            ? 'trending_down'
                                            : 'trending_flat',
                                    color: currentData.length >= 2 &&
                                            currentData.last > currentData.first
                                        ? AppTheme
                                            .lightTheme.colorScheme.secondary
                                        : currentData.length >= 2 &&
                                                currentData.last <
                                                    currentData.first
                                            ? AppTheme
                                                .lightTheme.colorScheme.error
                                            : AppTheme.lightTheme.colorScheme
                                                .onSurfaceVariant,
                                    size: 20),
                                SizedBox(width: 1.w),
                                Text(
                                    currentData.length >= 2 &&
                                            currentData.last > currentData.first
                                        ? 'Improving'
                                        : currentData.length >= 2 &&
                                                currentData.last <
                                                    currentData.first
                                            ? 'Declining'
                                            : 'Stable',
                                    style: AppTheme
                                        .lightTheme.textTheme.labelMedium
                                        ?.copyWith(
                                            color: currentData.length >= 2 &&
                                                    currentData.last >
                                                        currentData.first
                                                ? AppTheme.lightTheme
                                                    .colorScheme.secondary
                                                : currentData.length >= 2 &&
                                                        currentData.last <
                                                            currentData.first
                                                    ? AppTheme.lightTheme
                                                        .colorScheme.error
                                                    : AppTheme
                                                        .lightTheme
                                                        .colorScheme
                                                        .onSurfaceVariant,
                                            fontWeight: FontWeight.w600)),
                              ]),
                        ]))),
              ]),
              SizedBox(height: 3.h),
              Container(
                  height: 20.h,
                  child: BarChart(BarChartData(
                      alignment: BarChartAlignment.spaceAround,
                      maxY: 100,
                      barTouchData: BarTouchData(
                          enabled: true,
                          touchTooltipData: BarTouchTooltipData(getTooltipItem:
                              (group, groupIndex, rod, rodIndex) {
                            return BarTooltipItem(
                                '${rod.toY.toInt()}%',
                                AppTheme.lightTheme.textTheme.labelMedium!
                                    .copyWith(
                                        color: AppTheme
                                            .lightTheme.colorScheme.onSurface,
                                        fontWeight: FontWeight.w600));
                          })),
                      titlesData: FlTitlesData(
                          show: true,
                          bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                  showTitles: true,
                                  getTitlesWidget: (value, meta) {
                                    final index = value.toInt();
                                    if (index >= 0 && index < labels.length) {
                                      return Padding(
                                          padding: EdgeInsets.only(top: 1.h),
                                          child: Text(labels[index],
                                              style: AppTheme.lightTheme
                                                  .textTheme.labelSmall
                                                  ?.copyWith(
                                                      color: AppTheme
                                                          .lightTheme
                                                          .colorScheme
                                                          .onSurfaceVariant)));
                                    }
                                    return SizedBox.shrink();
                                  })),
                          leftTitles: AxisTitles(
                              sideTitles: SideTitles(
                                  showTitles: true,
                                  reservedSize: 8.w,
                                  getTitlesWidget: (value, meta) {
                                    if (value % 25 == 0) {
                                      return Text('${value.toInt()}',
                                          style: AppTheme
                                              .lightTheme.textTheme.labelSmall
                                              ?.copyWith(
                                                  color: AppTheme
                                                      .lightTheme
                                                      .colorScheme
                                                      .onSurfaceVariant));
                                    }
                                    return SizedBox.shrink();
                                  })),
                          topTitles: AxisTitles(
                              sideTitles: SideTitles(showTitles: false)),
                          rightTitles: AxisTitles(
                              sideTitles: SideTitles(showTitles: false))),
                      borderData: FlBorderData(show: false),
                      gridData: FlGridData(
                          show: true,
                          horizontalInterval: 25,
                          getDrawingHorizontalLine: (value) {
                            return FlLine(
                                color: AppTheme.lightTheme.colorScheme.outline
                                    .withValues(alpha: 0.2),
                                strokeWidth: 1);
                          },
                          drawVerticalLine: false),
                      barGroups: currentData
                          .asMap()
                          .entries
                          .map((entry) =>
                              BarChartGroupData(x: entry.key, barRods: [
                                BarChartRodData(
                                    toY: entry.value,
                                    color:
                                        AppTheme.lightTheme.colorScheme.primary,
                                    width: 6.w,
                                    borderRadius: BorderRadius.circular(4)),
                              ]))
                          .toList()))),
            ])));
  }
}
