import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import '../../models/student_model.dart';
import '../../services/comprehensive_mock_data.dart';

class StudentAnalyticsTab extends StatefulWidget {
  const StudentAnalyticsTab({Key? key}) : super(key: key);

  @override
  State<StudentAnalyticsTab> createState() => _StudentAnalyticsTabState();
}

class _StudentAnalyticsTabState extends State<StudentAnalyticsTab> {
  final List<AttendanceStats> attendanceStats = ComprehensiveMockData.getAttendanceStats();
  
  // Calculate overall attendance
  double get overallAttendance {
    if (attendanceStats.isEmpty) return 0.0;
    final totalClasses = attendanceStats.fold<int>(0, (sum, stat) => sum + stat.totalClasses);
    final attendedClasses = attendanceStats.fold<int>(0, (sum, stat) => sum + stat.attendedClasses);
    return totalClasses > 0 ? (attendedClasses / totalClasses) * 100 : 0.0;
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildOverallAttendanceCard(),
          const SizedBox(height: 24),
          _buildMonthSummary(),
          const SizedBox(height: 24),
          _buildCourseWiseAttendance(),
        ],
      ),
    );
  }

  Widget _buildOverallAttendanceCard() {
    final hasCompleteAttendance = overallAttendance >= 75.0;
    final color = overallAttendance >= 90
        ? Colors.green
        : overallAttendance >= 75
            ? Colors.lightGreen
            : overallAttendance >= 60
                ? Colors.orange
                : Colors.red;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color, color.withOpacity(0.7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            'Overall Attendance',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 20),
          CircularPercentIndicator(
            radius: 80,
            lineWidth: 12,
            percent: overallAttendance / 100,
            center: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${overallAttendance.toStringAsFixed(1)}%',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  hasCompleteAttendance ? 'Complete ✓' : 'Below 75%',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            progressColor: Colors.white,
            backgroundColor: Colors.white.withOpacity(0.3),
            circularStrokeCap: CircularStrokeCap.round,
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatItem('Present', '${_getTotalPresent()}'),
              Container(width: 1, height: 30, color: Colors.white.withOpacity(0.3)),
              _buildStatItem('Absent', '${_getTotalAbsent()}'),
              Container(width: 1, height: 30, color: Colors.white.withOpacity(0.3)),
              _buildStatItem('Total', '${_getTotalClasses()}'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.8),
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildMonthSummary() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'This Month Summary',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildSummaryCard(
                icon: Icons.check_circle,
                label: 'Classes Attended',
                value: '${_getTotalPresent()}',
                color: Colors.green,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildSummaryCard(
                icon: Icons.cancel,
                label: 'Classes Missed',
                value: '${_getTotalAbsent()}',
                color: Colors.red,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSummaryCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(height: 12),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: color.withOpacity(0.8),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCourseWiseAttendance() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Course-wise Attendance',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 16),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: attendanceStats.length,
          itemBuilder: (context, index) {
            return _buildCourseCard(attendanceStats[index]);
          },
        ),
      ],
    );
  }

  Widget _buildCourseCard(AttendanceStats stats) {
    final color = stats.percentage >= 90
        ? Colors.green
        : stats.percentage >= 75
            ? Colors.lightGreen
            : stats.percentage >= 60
                ? Colors.orange
                : Colors.red;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      stats.courseName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Course ID: ${stats.courseId}',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '${stats.percentage.toStringAsFixed(1)}%',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (stats.hasCompleteAttendance) ...[
                      const SizedBox(width: 4),
                      const Icon(Icons.check, color: Colors.white, size: 14),
                    ],
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: stats.percentage / 100,
              backgroundColor: Colors.grey[200],
              color: color,
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 12),
          // Statistics
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildCourseStatItem('Present', stats.attendedClasses, Colors.green),
              _buildCourseStatItem('Absent', stats.absentClasses, Colors.red),
              _buildCourseStatItem('Total', stats.totalClasses, Colors.blue),
            ],
          ),
          // Warning message if below threshold
          if (!stats.hasCompleteAttendance) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.orange.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Icon(Icons.warning_amber, color: Colors.orange[700], size: 16),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Below 75% - Need ${_classesNeededFor75(stats)} more classes',
                      style: TextStyle(
                        color: Colors.orange[700],
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCourseStatItem(String label, int value, Color color) {
    return Column(
      children: [
        Text(
          '$value',
          style: TextStyle(
            color: color,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 11,
          ),
        ),
      ],
    );
  }

  int _getTotalClasses() {
    return attendanceStats.fold<int>(0, (sum, stat) => sum + stat.totalClasses);
  }

  int _getTotalPresent() {
    return attendanceStats.fold<int>(0, (sum, stat) => sum + stat.attendedClasses);
  }

  int _getTotalAbsent() {
    return attendanceStats.fold<int>(0, (sum, stat) => sum + stat.absentClasses);
  }

  int _classesNeededFor75(AttendanceStats stats) {
    // Calculate how many more classes needed to reach 75%
    final needed = ((stats.totalClasses * 0.75) - stats.attendedClasses).ceil();
    return needed > 0 ? needed : 0;
  }
}
