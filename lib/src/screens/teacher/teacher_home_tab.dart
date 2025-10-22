import 'package:flutter/material.dart';
import '../../models/teacher_model.dart';
import '../../services/comprehensive_mock_data.dart';
import 'package:intl/intl.dart';

class TeacherHomeTab extends StatefulWidget {
  const TeacherHomeTab({Key? key}) : super(key: key);

  @override
  State<TeacherHomeTab> createState() => _TeacherHomeTabState();
}

class _TeacherHomeTabState extends State<TeacherHomeTab> {
  final List<TeacherClass> todayClasses = ComprehensiveMockData.getTeacherClasses();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTodaySummary(),
          const SizedBox(height: 24),
          _buildClassesHeader(),
          const SizedBox(height: 12),
          _buildClassesList(),
        ],
      ),
    );
  }

  Widget _buildTodaySummary() {
    final totalClasses = todayClasses.length;
    final activeClasses = todayClasses.where((c) => c.isActive).length;
    final cancelledClasses = todayClasses.where((c) => c.isCancelled).length;

    return Row(
      children: [
        Expanded(
          child: _buildSummaryCard(
            icon: Icons.class_,
            label: 'Total Classes',
            value: '$totalClasses',
            color: Colors.blue,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildSummaryCard(
            icon: Icons.play_circle,
            label: 'Active Now',
            value: '$activeClasses',
            color: Colors.green,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildSummaryCard(
            icon: Icons.cancel,
            label: 'Cancelled',
            value: '$cancelledClasses',
            color: Colors.red,
          ),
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
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 8),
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
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildClassesHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Today\'s Schedule',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.add_circle, size: 28),
          tooltip: 'Add Class',
        ),
      ],
    );
  }

  Widget _buildClassesList() {
    if (todayClasses.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            children: [
              Icon(
                Icons.event_busy,
                size: 64,
                color: Colors.grey[400],
              ),
              const SizedBox(height: 16),
              Text(
                'No classes scheduled today',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: todayClasses.length,
      itemBuilder: (context, index) {
        return _buildClassCard(todayClasses[index]);
      },
    );
  }

  Widget _buildClassCard(TeacherClass classItem) {
    final isActive = classItem.isActive;
    final isCancelled = classItem.isCancelled;
    final attendancePercentage = classItem.getAttendancePercentage();
    
    Color statusColor;
    String statusText;
    
    if (isCancelled) {
      statusColor = Colors.red;
      statusText = 'Cancelled';
    } else if (isActive) {
      statusColor = Colors.green;
      statusText = 'Ongoing';
    } else {
      statusColor = Colors.blue;
      statusText = 'Scheduled';
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isActive
              ? Colors.green.withOpacity(0.5)
              : isCancelled
                  ? Colors.red.withOpacity(0.5)
                  : Colors.grey.withOpacity(0.2),
          width: isActive || isCancelled ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // Time badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.access_time, size: 14, color: statusColor),
                      const SizedBox(width: 4),
                      Text(
                        '${_formatTime(classItem.startTime)} - ${_formatTime(classItem.endTime)}',
                        style: TextStyle(
                          color: statusColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                // Status badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    statusText,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Course info
            Text(
              classItem.courseName,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              classItem.courseCode,
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 12),
            // Room info
            Row(
              children: [
                Icon(Icons.room, size: 16, color: Colors.grey[600]),
                const SizedBox(width: 6),
                Text(
                  classItem.roomNumber,
                  style: TextStyle(
                    color: Colors.grey[700],
                    fontSize: 13,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Attendance info for active class
            if (isActive) ...[
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.people, color: Colors.green, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${classItem.presentCount}/${classItem.enrolledStudents} Present',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 4),
                          LinearProgressIndicator(
                            value: attendancePercentage / 100,
                            backgroundColor: Colors.grey[200],
                            color: Colors.green,
                            minHeight: 6,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '${attendancePercentage.toStringAsFixed(0)}%',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
            ],
            // Action buttons
            Row(
              children: [
                if (!isActive && !isCancelled) ...[
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _startClass(classItem),
                      icon: const Icon(Icons.play_arrow, size: 18),
                      label: const Text('Start Class'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
                if (isActive) ...[
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _viewAttendance(classItem),
                      icon: const Icon(Icons.people, size: 18),
                      label: const Text('View Attendance'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _endClass(classItem),
                      icon: const Icon(Icons.stop, size: 18),
                      label: const Text('End Class'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],
                if (!isCancelled) ...[
                  IconButton(
                    onPressed: () => _cancelClass(classItem),
                    icon: const Icon(Icons.cancel, color: Colors.red),
                    tooltip: 'Cancel Class',
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatTime(DateTime time) {
    return DateFormat('HH:mm').format(time);
  }

  void _startClass(TeacherClass classItem) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Start Class'),
        content: Text('Start class for ${classItem.courseName}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                // Update class status (in real app, this would update backend)
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Class started - Bluetooth attendance active')),
              );
            },
            child: const Text('Start'),
          ),
        ],
      ),
    );
  }

  void _endClass(TeacherClass classItem) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('End Class'),
        content: Text('End class for ${classItem.courseName}?\nFinal attendance will be saved.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Class ended - Attendance saved')),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
            child: const Text('End Class'),
          ),
        ],
      ),
    );
  }

  void _cancelClass(TeacherClass classItem) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cancel Class'),
        content: Text('Are you sure you want to cancel ${classItem.courseName}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('No'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                // Update cancelled status
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Class cancelled')),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Cancel Class'),
          ),
        ],
      ),
    );
  }

  void _viewAttendance(TeacherClass classItem) {
    // Navigate to attendance view (will be implemented)
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Opening attendance details...')),
    );
  }
}
