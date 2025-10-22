import 'package:flutter/material.dart';
import '../../models/student_model.dart';
import '../../models/teacher_model.dart';
import '../../services/comprehensive_mock_data.dart';

class AdminManagementTab extends StatefulWidget {
  const AdminManagementTab({Key? key}) : super(key: key);

  @override
  State<AdminManagementTab> createState() => _AdminManagementTabState();
}

class _AdminManagementTabState extends State<AdminManagementTab> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildSearchBar(),
        _buildTabBar(),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildStudentsTab(),
              _buildTeachersTab(),
              _buildSchedulesTab(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      margin: const EdgeInsets.all(16),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'Search...',
          prefixIcon: const Icon(Icons.search),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    setState(() {
                      _searchController.clear();
                      _searchQuery = '';
                    });
                  },
                )
              : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          filled: true,
          fillColor: Colors.white,
        ),
        onChanged: (value) {
          setState(() => _searchQuery = value.toLowerCase());
        },
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: TabBar(
        controller: _tabController,
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: BoxDecoration(
          color: Theme.of(context).colorScheme.primary,
          borderRadius: BorderRadius.circular(12),
        ),
        labelColor: Colors.white,
        unselectedLabelColor: Colors.grey[700],
        tabs: const [
          Tab(text: 'Students'),
          Tab(text: 'Teachers'),
          Tab(text: 'Schedules'),
        ],
      ),
    );
  }

  Widget _buildStudentsTab() {
    final students = ComprehensiveMockData.students
        .where((s) => 
            _searchQuery.isEmpty ||
            s.name.toLowerCase().contains(_searchQuery) ||
            s.rollNumber.toLowerCase().contains(_searchQuery))
        .toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${students.length} Students',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              ElevatedButton.icon(
                onPressed: _addStudent,
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Add Student'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: students.isEmpty
              ? _buildEmptyState('No students found')
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: students.length,
                  itemBuilder: (context, index) {
                    return _buildStudentCard(students[index]);
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildStudentCard(StudentProfile student) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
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
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.blue.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.person, color: Colors.blue),
        ),
        title: Text(
          student.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text('Roll: ${student.rollNumber}'),
            Text('${student.department} • ${student.year}'),
          ],
        ),
        trailing: PopupMenuButton(
          icon: const Icon(Icons.more_vert),
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 'view',
              child: Row(
                children: [
                  Icon(Icons.visibility, size: 20),
                  SizedBox(width: 8),
                  Text('View Details'),
                ],
              ),
            ),
            const PopupMenuItem(
              value: 'edit',
              child: Row(
                children: [
                  Icon(Icons.edit, size: 20, color: Colors.blue),
                  SizedBox(width: 8),
                  Text('Edit'),
                ],
              ),
            ),
            const PopupMenuItem(
              value: 'delete',
              child: Row(
                children: [
                  Icon(Icons.delete, size: 20, color: Colors.red),
                  SizedBox(width: 8),
                  Text('Delete', style: TextStyle(color: Colors.red)),
                ],
              ),
            ),
          ],
          onSelected: (value) => _handleStudentAction(value as String, student),
        ),
      ),
    );
  }

  Widget _buildTeachersTab() {
    final teachers = ComprehensiveMockData.teachers
        .where((t) => 
            _searchQuery.isEmpty ||
            t.name.toLowerCase().contains(_searchQuery) ||
            t.employeeId.toLowerCase().contains(_searchQuery))
        .toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${teachers.length} Teachers',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              ElevatedButton.icon(
                onPressed: _addTeacher,
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Add Teacher'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: teachers.isEmpty
              ? _buildEmptyState('No teachers found')
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: teachers.length,
                  itemBuilder: (context, index) {
                    return _buildTeacherCard(teachers[index]);
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildTeacherCard(TeacherProfile teacher) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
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
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.purple.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.person, color: Colors.purple),
        ),
        title: Text(
          teacher.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text('ID: ${teacher.employeeId}'),
            Text('${teacher.designation} • ${teacher.department}'),
            const SizedBox(height: 4),
            Wrap(
              spacing: 4,
              children: teacher.subjects.take(2).map((subject) {
                return Chip(
                  label: Text(subject, style: const TextStyle(fontSize: 10)),
                  backgroundColor: Colors.purple.withOpacity(0.1),
                  padding: EdgeInsets.zero,
                  visualDensity: VisualDensity.compact,
                );
              }).toList(),
            ),
          ],
        ),
        trailing: PopupMenuButton(
          icon: const Icon(Icons.more_vert),
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 'view',
              child: Row(
                children: [
                  Icon(Icons.visibility, size: 20),
                  SizedBox(width: 8),
                  Text('View Details'),
                ],
              ),
            ),
            const PopupMenuItem(
              value: 'edit',
              child: Row(
                children: [
                  Icon(Icons.edit, size: 20, color: Colors.blue),
                  SizedBox(width: 8),
                  Text('Edit'),
                ],
              ),
            ),
            const PopupMenuItem(
              value: 'delete',
              child: Row(
                children: [
                  Icon(Icons.delete, size: 20, color: Colors.red),
                  SizedBox(width: 8),
                  Text('Delete', style: TextStyle(color: Colors.red)),
                ],
              ),
            ),
          ],
          onSelected: (value) => _handleTeacherAction(value as String, teacher),
        ),
      ),
    );
  }

  Widget _buildSchedulesTab() {
    final schedules = ComprehensiveMockData.getTodaySchedule();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${schedules.length} Classes',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              ElevatedButton.icon(
                onPressed: _addSchedule,
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Create Schedule'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: schedules.isEmpty
              ? _buildEmptyState('No schedules found')
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: schedules.length,
                  itemBuilder: (context, index) {
                    return _buildScheduleCard(schedules[index]);
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildScheduleCard(ClassSchedule schedule) {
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
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.orange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.schedule, color: Colors.orange[700], size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      schedule.courseName,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      schedule.courseCode,
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.more_vert),
                onPressed: () => _handleScheduleAction(schedule),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildScheduleInfo(Icons.person, schedule.teacherName),
              const SizedBox(width: 16),
              _buildScheduleInfo(Icons.room, schedule.roomNumber),
            ],
          ),
          const SizedBox(height: 8),
          _buildScheduleInfo(Icons.access_time, 
              '${schedule.startTime.hour}:${schedule.startTime.minute.toString().padLeft(2, '0')} - ${schedule.endTime.hour}:${schedule.endTime.minute.toString().padLeft(2, '0')}'),
        ],
      ),
    );
  }

  Widget _buildScheduleInfo(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: Colors.grey[600]),
        const SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(color: Colors.grey[700], fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildEmptyState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.inbox, size: 64, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            message,
            style: TextStyle(color: Colors.grey[600], fontSize: 16),
          ),
        ],
      ),
    );
  }

  // Action handlers
  void _addStudent() {
    _showAddEditDialog(
      title: 'Add New Student',
      fields: [
        'Name',
        'Roll Number',
        'Email',
        'Department',
        'Year',
        'Section',
      ],
      onSave: (data) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Student added successfully')),
        );
      },
    );
  }

  void _addTeacher() {
    _showAddEditDialog(
      title: 'Add New Teacher',
      fields: [
        'Name',
        'Employee ID',
        'Email',
        'Department',
        'Designation',
        'Subjects (comma-separated)',
      ],
      onSave: (data) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Teacher added successfully')),
        );
      },
    );
  }

  void _addSchedule() {
    _showAddEditDialog(
      title: 'Create Class Schedule',
      fields: [
        'Course Name',
        'Course Code',
        'Teacher',
        'Room Number',
        'Day',
        'Start Time',
        'End Time',
      ],
      onSave: (data) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Schedule created successfully')),
        );
      },
    );
  }

  void _handleStudentAction(String action, StudentProfile student) {
    switch (action) {
      case 'view':
        _showDetailsDialog('Student Details', [
          'Name: ${student.name}',
          'Roll: ${student.rollNumber}',
          'Department: ${student.department}',
          'Year: ${student.year}',
          'Section: ${student.section}',
          'Email: ${student.email}',
        ]);
        break;
      case 'edit':
        _showAddEditDialog(
          title: 'Edit Student',
          fields: ['Name', 'Email', 'Department'],
          initialValues: [student.name, student.email, student.department],
          onSave: (data) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${student.name} updated successfully')),
            );
          },
        );
        break;
      case 'delete':
        _showDeleteConfirmation('student', student.name);
        break;
    }
  }

  void _handleTeacherAction(String action, TeacherProfile teacher) {
    switch (action) {
      case 'view':
        _showDetailsDialog('Teacher Details', [
          'Name: ${teacher.name}',
          'Employee ID: ${teacher.employeeId}',
          'Department: ${teacher.department}',
          'Designation: ${teacher.designation}',
          'Email: ${teacher.email}',
          'Subjects: ${teacher.subjects.join(", ")}',
        ]);
        break;
      case 'edit':
        _showAddEditDialog(
          title: 'Edit Teacher',
          fields: ['Name', 'Email', 'Designation'],
          initialValues: [teacher.name, teacher.email, teacher.designation],
          onSave: (data) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${teacher.name} updated successfully')),
            );
          },
        );
        break;
      case 'delete':
        _showDeleteConfirmation('teacher', teacher.name);
        break;
    }
  }

  void _handleScheduleAction(ClassSchedule schedule) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.edit, color: Colors.blue),
              title: const Text('Edit Schedule'),
              onTap: () {
                Navigator.pop(context);
                _showAddEditDialog(
                  title: 'Edit Schedule',
                  fields: ['Course Name', 'Room Number', 'Time'],
                  onSave: (data) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Schedule updated')),
                    );
                  },
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete, color: Colors.red),
              title: const Text('Delete Schedule'),
              onTap: () {
                Navigator.pop(context);
                _showDeleteConfirmation('schedule', schedule.courseName);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showAddEditDialog({
    required String title,
    required List<String> fields,
    List<String>? initialValues,
    required Function(Map<String, String>) onSave,
  }) {
    final controllers = fields.map((f) => TextEditingController()).toList();
    if (initialValues != null) {
      for (var i = 0; i < initialValues.length && i < controllers.length; i++) {
        controllers[i].text = initialValues[i];
      }
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: fields.asMap().entries.map((entry) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: TextField(
                  controller: controllers[entry.key],
                  decoration: InputDecoration(
                    labelText: entry.value,
                    border: const OutlineInputBorder(),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              for (var c in controllers) {
                c.dispose();
              }
              Navigator.pop(context);
            },
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final data = <String, String>{};
              for (var i = 0; i < fields.length; i++) {
                data[fields[i]] = controllers[i].text;
              }
              onSave(data);
              for (var c in controllers) {
                c.dispose();
              }
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showDetailsDialog(String title, List<String> details) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: details.map((detail) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(detail),
          )).toList(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmation(String type, String name) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete $type'),
        content: Text('Are you sure you want to delete $name?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('$name deleted successfully')),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
