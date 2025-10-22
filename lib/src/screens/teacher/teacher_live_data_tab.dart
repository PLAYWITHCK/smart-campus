import 'package:flutter/material.dart';
import '../../models/teacher_model.dart';
import '../../services/comprehensive_mock_data.dart';
import 'package:intl/intl.dart';

class TeacherLiveDataTab extends StatefulWidget {
  const TeacherLiveDataTab({Key? key}) : super(key: key);

  @override
  State<TeacherLiveDataTab> createState() => _TeacherLiveDataTabState();
}

class _TeacherLiveDataTabState extends State<TeacherLiveDataTab> {
  final List<StudentAttendanceDetail> studentDetails = 
      ComprehensiveMockData.getStudentAttendanceDetails();
  String _filter = 'All'; // All, Present, Absent

  List<StudentAttendanceDetail> get filteredStudents {
    switch (_filter) {
      case 'Present':
        return studentDetails.where((s) => s.isPresent).toList();
      case 'Absent':
        return studentDetails.where((s) => !s.isPresent).toList();
      default:
        return studentDetails;
    }
  }

  @override
  Widget build(BuildContext context) {
    final presentCount = studentDetails.where((s) => s.isPresent).length;
    final absentCount = studentDetails.where((s) => !s.isPresent).length;
    final autoDetected = studentDetails.where((s) => s.isAutoDetected).length;

    return Column(
      children: [
        _buildLiveStats(presentCount, absentCount, autoDetected),
        _buildFilterTabs(),
        Expanded(
          child: _buildStudentList(),
        ),
      ],
    );
  }

  Widget _buildLiveStats(int present, int absent, int autoDetected) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue[600]!, Colors.blue[400]!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.live_tv, color: Colors.white, size: 28),
              const SizedBox(width: 12),
              const Text(
                'Live Attendance',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Colors.greenAccent,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Text(
                      'LIVE',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _buildStatBox(
                  icon: Icons.check_circle,
                  label: 'Present',
                  value: '$present',
                  color: Colors.green,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatBox(
                  icon: Icons.cancel,
                  label: 'Absent',
                  value: '$absent',
                  color: Colors.red,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatBox(
                  icon: Icons.bluetooth_connected,
                  label: 'Auto Detected',
                  value: '$autoDetected',
                  color: Colors.blue,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatBox({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.white, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterTabs() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildFilterTab('All', studentDetails.length),
          ),
          Expanded(
            child: _buildFilterTab('Present', studentDetails.where((s) => s.isPresent).length),
          ),
          Expanded(
            child: _buildFilterTab('Absent', studentDetails.where((s) => !s.isPresent).length),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterTab(String label, int count) {
    final isSelected = _filter == label;
    return GestureDetector(
      onTap: () => setState(() => _filter = label),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? Theme.of(context).colorScheme.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.grey[700],
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '$count',
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.grey[600],
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStudentList() {
    if (filteredStudents.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.people_outline, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              'No students found',
              style: TextStyle(color: Colors.grey[600], fontSize: 16),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: filteredStudents.length,
      itemBuilder: (context, index) {
        return _buildStudentCard(filteredStudents[index]);
      },
    );
  }

  Widget _buildStudentCard(StudentAttendanceDetail student) {
    final statusColor = student.isPresent ? Colors.green : Colors.red;
    final statusIcon = student.isPresent ? Icons.check_circle : Icons.cancel;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: statusColor.withOpacity(0.3),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Status indicator
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(statusIcon, color: statusColor, size: 24),
          ),
          const SizedBox(width: 16),
          // Student info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  student.studentName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Roll: ${student.rollNumber}',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 13,
                  ),
                ),
                if (student.isAutoDetected && student.detectedAt != null) ...[
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.bluetooth, size: 12, color: Colors.blue[600]),
                      const SizedBox(width: 4),
                      Text(
                        'Auto-detected at ${_formatTime(student.detectedAt!)}',
                        style: TextStyle(
                          color: Colors.blue[600],
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          // Action buttons
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: () => _editAttendance(student),
                icon: const Icon(Icons.edit, size: 20),
                tooltip: 'Edit',
                color: Colors.blue,
              ),
              PopupMenuButton(
                icon: const Icon(Icons.more_vert, size: 20),
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: 'mark_present',
                    child: Row(
                      children: [
                        Icon(Icons.check, color: Colors.green, size: 20),
                        SizedBox(width: 8),
                        Text('Mark Present'),
                      ],
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'mark_absent',
                    child: Row(
                      children: [
                        Icon(Icons.close, color: Colors.red, size: 20),
                        SizedBox(width: 8),
                        Text('Mark Absent'),
                      ],
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'mark_late',
                    child: Row(
                      children: [
                        Icon(Icons.schedule, color: Colors.orange, size: 20),
                        SizedBox(width: 8),
                        Text('Mark Late'),
                      ],
                    ),
                  ),
                ],
                onSelected: (value) => _handleStudentAction(value as String, student),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime time) {
    return DateFormat('HH:mm').format(time);
  }

  void _editAttendance(StudentAttendanceDetail student) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Edit Attendance - ${student.studentName}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.check_circle, color: Colors.green),
              title: const Text('Present'),
              onTap: () {
                Navigator.pop(context);
                _updateAttendance(student, true);
              },
            ),
            ListTile(
              leading: const Icon(Icons.cancel, color: Colors.red),
              title: const Text('Absent'),
              onTap: () {
                Navigator.pop(context);
                _updateAttendance(student, false);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _handleStudentAction(String action, StudentAttendanceDetail student) {
    switch (action) {
      case 'mark_present':
        _updateAttendance(student, true);
        break;
      case 'mark_absent':
        _updateAttendance(student, false);
        break;
      case 'mark_late':
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${student.studentName} marked as late')),
        );
        break;
    }
  }

  void _updateAttendance(StudentAttendanceDetail student, bool isPresent) {
    setState(() {
      // Update in real app
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${student.studentName} marked as ${isPresent ? "present" : "absent"}',
        ),
      ),
    );
  }
}
