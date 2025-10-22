import '../models/user_model.dart';
import '../models/course_model.dart';
import '../models/attendance_model.dart';

/// Mock database service for Windows builds (Firebase not supported)
class MockDatabaseService {
  // Mock create user
  Future<void> createUser(UserModel user) async {
    await Future.delayed(const Duration(milliseconds: 500));
    print('Mock: Created user ${user.id}');
  }

  // Mock get user data
  Future<Map<String, dynamic>?> getUserData(String userId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return {
      'id': userId,
      'name': 'Test User',
      'email': 'test@example.com',
      'role': 'student',
    };
  }

  // Mock update user
  Future<void> updateUser(UserModel user) async {
    await Future.delayed(const Duration(milliseconds: 500));
    print('Mock: Updated user ${user.id}');
  }

  // Mock get courses
  Future<List<Course>> getCourses({String? department}) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [];
  }

  // Mock enroll in course
  Future<void> enrollInCourse(String courseId, String studentId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    print('Mock: Enrolled student $studentId in course $courseId');
  }

  // Mock mark attendance
  Future<void> markAttendance(AttendanceRecord record) async {
    await Future.delayed(const Duration(milliseconds: 500));
    print('Mock: Marked attendance for ${record.studentId}');
  }

  // Mock get student attendance
  Future<List<AttendanceRecord>> getStudentAttendance(
    String studentId, {
    String? courseId,
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [];
  }
}
