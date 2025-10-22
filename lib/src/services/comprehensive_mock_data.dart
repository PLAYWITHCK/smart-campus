import '../models/student_model.dart';
import '../models/teacher_model.dart';
import '../models/admin_model.dart';
import '../models/user_model.dart';
import '../models/course_model.dart';
import '../models/attendance_model.dart';

/// Comprehensive mock data service for the Smart Campus System
class ComprehensiveMockData {
  // Sample students
  static final List<StudentProfile> students = [
    StudentProfile(
      id: 'STU001',
      name: 'Rahul Sharma',
      rollNumber: 'CS2021001',
      birthDate: DateTime(2003, 5, 15),
      photoUrl: null,
      email: 'rahul.sharma@college.edu',
      department: 'Computer Science',
      year: '3rd Year',
      section: 'A',
      bluetoothId: 'BT_STU001',
    ),
    StudentProfile(
      id: 'STU002',
      name: 'Priya Patel',
      rollNumber: 'CS2021002',
      birthDate: DateTime(2003, 8, 22),
      photoUrl: null,
      email: 'priya.patel@college.edu',
      department: 'Computer Science',
      year: '3rd Year',
      section: 'A',
      bluetoothId: 'BT_STU002',
    ),
    StudentProfile(
      id: 'STU003',
      name: 'Amit Kumar',
      rollNumber: 'CS2021003',
      birthDate: DateTime(2003, 3, 10),
      photoUrl: null,
      email: 'amit.kumar@college.edu',
      department: 'Computer Science',
      year: '3rd Year',
      section: 'A',
      bluetoothId: 'BT_STU003',
    ),
  ];

  // Sample teachers
  static final List<TeacherProfile> teachers = [
    TeacherProfile(
      id: 'TCH001',
      name: 'Dr. Suresh Mehta',
      employeeId: 'EMP001',
      photoUrl: null,
      email: 'suresh.mehta@college.edu',
      department: 'Computer Science',
      subjects: ['Data Structures', 'Algorithms', 'Database Management'],
      designation: 'Associate Professor',
    ),
    TeacherProfile(
      id: 'TCH002',
      name: 'Prof. Anjali Verma',
      employeeId: 'EMP002',
      photoUrl: null,
      email: 'anjali.verma@college.edu',
      department: 'Computer Science',
      subjects: ['Operating Systems', 'Computer Networks'],
      designation: 'Assistant Professor',
    ),
  ];

  // Sample class schedules for today
  static List<ClassSchedule> getTodaySchedule() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    
    return [
      ClassSchedule(
        id: 'CLS001',
        courseName: 'Data Structures',
        courseCode: 'CS301',
        teacherName: 'Dr. Suresh Mehta',
        roomNumber: 'Room 201',
        startTime: today.add(const Duration(hours: 9)),
        endTime: today.add(const Duration(hours: 10)),
        day: _getDayName(now.weekday),
        type: 'Lecture',
      ),
      ClassSchedule(
        id: 'CLS002',
        courseName: 'Operating Systems',
        courseCode: 'CS302',
        teacherName: 'Prof. Anjali Verma',
        roomNumber: 'Room 305',
        startTime: today.add(const Duration(hours: 11)),
        endTime: today.add(const Duration(hours: 12)),
        day: _getDayName(now.weekday),
        type: 'Lecture',
      ),
      ClassSchedule(
        id: 'CLS003',
        courseName: 'Database Lab',
        courseCode: 'CS303',
        teacherName: 'Dr. Suresh Mehta',
        roomNumber: 'Lab 1',
        startTime: today.add(const Duration(hours: 14)),
        endTime: today.add(const Duration(hours: 16)),
        day: _getDayName(now.weekday),
        type: 'Lab',
      ),
    ];
  }

  // Sample events
  static final List<Event> events = [
    Event(
      id: 'EVT001',
      title: 'Annual Tech Fest',
      description: 'Three-day technology festival with competitions, workshops, and guest lectures.',
      date: DateTime.now().add(const Duration(days: 15)),
      location: 'Main Auditorium',
      type: 'Competition',
      isRegistered: false,
    ),
    Event(
      id: 'EVT002',
      title: 'Coding Hackathon',
      description: '24-hour coding competition with exciting prizes.',
      date: DateTime.now().add(const Duration(days: 7)),
      location: 'Computer Lab',
      type: 'Competition',
      isRegistered: true,
    ),
    Event(
      id: 'EVT003',
      title: 'Guest Lecture on AI/ML',
      description: 'Industry expert talk on latest trends in Artificial Intelligence.',
      date: DateTime.now().add(const Duration(days: 3)),
      location: 'Seminar Hall',
      type: 'Seminar',
      isRegistered: false,
    ),
  ];

  // Sample attendance statistics
  static List<AttendanceStats> getAttendanceStats() {
    return [
      AttendanceStats(
        courseId: 'CS301',
        courseName: 'Data Structures',
        totalClasses: 40,
        attendedClasses: 35,
        absentClasses: 5,
        percentage: 87.5,
        hasCompleteAttendance: true,
      ),
      AttendanceStats(
        courseId: 'CS302',
        courseName: 'Operating Systems',
        totalClasses: 38,
        attendedClasses: 30,
        absentClasses: 8,
        percentage: 78.9,
        hasCompleteAttendance: true,
      ),
      AttendanceStats(
        courseId: 'CS303',
        courseName: 'Database Management',
        totalClasses: 35,
        attendedClasses: 25,
        absentClasses: 10,
        percentage: 71.4,
        hasCompleteAttendance: false,
      ),
      AttendanceStats(
        courseId: 'CS304',
        courseName: 'Computer Networks',
        totalClasses: 42,
        attendedClasses: 38,
        absentClasses: 4,
        percentage: 90.5,
        hasCompleteAttendance: true,
      ),
    ];
  }

  // Sample teacher classes for today
  static List<TeacherClass> getTeacherClasses() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    
    return [
      TeacherClass(
        id: 'TCL001',
        courseName: 'Data Structures',
        courseCode: 'CS301',
        roomNumber: 'Room 201',
        startTime: today.add(const Duration(hours: 9)),
        endTime: today.add(const Duration(hours: 10)),
        day: _getDayName(now.weekday),
        enrolledStudents: 45,
        presentCount: 38,
        isActive: now.hour == 9,
        isCancelled: false,
      ),
      TeacherClass(
        id: 'TCL002',
        courseName: 'Database Lab',
        courseCode: 'CS303',
        roomNumber: 'Lab 1',
        startTime: today.add(const Duration(hours: 14)),
        endTime: today.add(const Duration(hours: 16)),
        day: _getDayName(now.weekday),
        enrolledStudents: 40,
        presentCount: 0,
        isActive: false,
        isCancelled: false,
      ),
    ];
  }

  // Sample student attendance details for teachers
  static List<StudentAttendanceDetail> getStudentAttendanceDetails() {
    final now = DateTime.now();
    
    return [
      StudentAttendanceDetail(
        studentId: 'STU001',
        studentName: 'Rahul Sharma',
        rollNumber: 'CS2021001',
        isPresent: true,
        detectedAt: now.subtract(const Duration(minutes: 15)),
        isAutoDetected: true,
        status: 'Present',
      ),
      StudentAttendanceDetail(
        studentId: 'STU002',
        studentName: 'Priya Patel',
        rollNumber: 'CS2021002',
        isPresent: true,
        detectedAt: now.subtract(const Duration(minutes: 12)),
        isAutoDetected: true,
        status: 'Present',
      ),
      StudentAttendanceDetail(
        studentId: 'STU003',
        studentName: 'Amit Kumar',
        rollNumber: 'CS2021003',
        isPresent: false,
        detectedAt: null,
        isAutoDetected: false,
        status: 'Absent',
      ),
    ];
  }

  // Sample system statistics for admin
  static SystemStats getSystemStats() {
    return SystemStats(
      totalStudents: 450,
      totalTeachers: 45,
      totalDepartments: 8,
      totalCourses: 120,
      overallAttendanceRate: 82.5,
      activeClasses: 12,
      todayEvents: 3,
    );
  }

  // Sample department attendance for reports
  static List<DepartmentAttendance> getDepartmentAttendance() {
    return [
      DepartmentAttendance(
        departmentName: 'Computer Science',
        totalStudents: 180,
        attendancePercentage: 85.5,
        studentsWithCompleteAttendance: 142,
      ),
      DepartmentAttendance(
        departmentName: 'Electronics',
        totalStudents: 150,
        attendancePercentage: 80.2,
        studentsWithCompleteAttendance: 115,
      ),
      DepartmentAttendance(
        departmentName: 'Mechanical',
        totalStudents: 120,
        attendancePercentage: 78.5,
        studentsWithCompleteAttendance: 90,
      ),
    ];
  }

  // Sample notifications
  static List<Notification> getNotifications() {
    return [
      Notification(
        id: 'NOT001',
        title: 'Exam Schedule Released',
        message: 'Mid-semester examination schedule has been published. Check your schedule.',
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
        targetGroup: 'All',
        priority: 'High',
      ),
      Notification(
        id: 'NOT002',
        title: 'Library Closure',
        message: 'Library will remain closed on Sunday for maintenance.',
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        targetGroup: 'Students',
        priority: 'Medium',
      ),
      Notification(
        id: 'NOT003',
        title: 'Faculty Meeting',
        message: 'All faculty members are requested to attend the meeting at 3 PM.',
        createdAt: DateTime.now().subtract(const Duration(hours: 5)),
        targetGroup: 'Teachers',
        priority: 'High',
      ),
    ];
  }

  // Helper to get day name
  static String _getDayName(int weekday) {
    const days = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    return days[weekday - 1];
  }

  // Get attendance records for a date range
  static List<AttendanceRecord> getAttendanceRecords({
    required String studentId,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    final records = <AttendanceRecord>[];
    final end = endDate ?? DateTime.now();
    final start = startDate ?? end.subtract(const Duration(days: 30));
    
    // Generate mock attendance records
    for (var i = 0; i < 20; i++) {
      final date = start.add(Duration(days: i));
      if (date.weekday <= 5) { // Monday to Friday
        records.add(AttendanceRecord(
          id: 'ATT_${studentId}_$i',
          studentId: studentId,
          courseId: 'CS301',
          date: date,
          status: i % 4 == 0 ? AttendanceStatus.absent : AttendanceStatus.present,
          checkInTime: date.add(const Duration(hours: 9)),
          checkOutTime: date.add(const Duration(hours: 10)),
          verifiedBy: 'TCH001',
          isVerified: true,
        ));
      }
    }
    
    return records;
  }
}
