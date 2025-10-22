import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_model.dart';
import '../models/course_model.dart';
import '../models/attendance_model.dart';

class DatabaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  // Users Collection
  final String _usersCollection = 'users';
  // Courses Collection
  final String _coursesCollection = 'courses';
  // Attendance Collection
  final String _attendanceCollection = 'attendance';

  // User Operations
  Future<void> createUser(UserModel user) async {
    try {
      await _firestore
          .collection(_usersCollection)
          .doc(user.id)
          .set(user.toJson());
    } catch (e) {
      print('Error creating user: $e');
      rethrow;
    }
  }

  Future<Map<String, dynamic>?> getUserData(String userId) async {
    try {
      final doc = await _firestore.collection(_usersCollection).doc(userId).get();
      return doc.data();
    } catch (e) {
      print('Error getting user data: $e');
      return null;
    }
  }

  Future<void> updateUser(UserModel user) async {
    try {
      await _firestore
          .collection(_usersCollection)
          .doc(user.id)
          .update(user.toJson());
    } catch (e) {
      print('Error updating user: $e');
      rethrow;
    }
  }

  // Course Operations
  Future<String> addCourse(Course course) async {
    try {
      final docRef = await _firestore.collection(_coursesCollection).add(course.toJson());
      return docRef.id;
    } catch (e) {
      print('Error adding course: $e');
      rethrow;
    }
  }

  Future<List<Course>> getCourses({String? department}) async {
    try {
      Query query = _firestore.collection(_coursesCollection);
      
      if (department != null) {
        query = query.where('department', isEqualTo: department);
      }
      
      final snapshot = await query.get();
      return snapshot.docs
          .map((doc) => Course.fromJson(doc.data() as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error getting courses: $e');
      return [];
    }
  }

  Future<void> enrollInCourse(String courseId, String studentId) async {
    try {
      await _firestore.collection(_coursesCollection).doc(courseId).update({
        'enrolledStudents': FieldValue.arrayUnion([studentId])
      });
    } catch (e) {
      print('Error enrolling in course: $e');
      rethrow;
    }
  }

  // Attendance Operations
  Future<void> markAttendance(AttendanceRecord record) async {
    try {
      await _firestore
          .collection(_attendanceCollection)
          .doc(record.id)
          .set(record.toJson());
    } catch (e) {
      print('Error marking attendance: $e');
      rethrow;
    }
  }

  Future<List<AttendanceRecord>> getStudentAttendance(
      String studentId, {
      String? courseId,
      DateTime? startDate,
      DateTime? endDate,
    }) async {
    try {
      Query query = _firestore
          .collection(_attendanceCollection)
          .where('studentId', isEqualTo: studentId);

      if (courseId != null) {
        query = query.where('courseId', isEqualTo: courseId);
      }
      
      if (startDate != null) {
        query = query.where('date', isGreaterThanOrEqualTo: startDate);
      }
      
      if (endDate != null) {
        query = query.where('date', isLessThanOrEqualTo: endDate);
      }
      
      final snapshot = await query.get();
      return snapshot.docs
          .map((doc) => AttendanceRecord.fromJson(doc.data() as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error getting attendance: $e');
      return [];
    }
  }

  // Bluetooth Attendance System
  Future<void> handleBluetoothAttendance({
    required String studentId,
    required String courseId,
    required bool isInRange,
  }) async {
    try {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      
      // Check if there's an existing record for today
      final query = await _firestore
          .collection(_attendanceCollection)
          .where('studentId', isEqualTo: studentId)
          .where('courseId', isEqualTo: courseId)
          .where('date', isGreaterThanOrEqualTo: today)
          .where('date', isLessThan: today.add(const Duration(days: 1)))
          .limit(1)
          .get();
      
      if (query.docs.isNotEmpty) {
        // Update existing record
        final doc = query.docs.first;
        final data = doc.data();
        
        if (isInRange && data['checkInTime'] == null) {
          // First time in range today - mark check-in
          await doc.reference.update({
            'checkInTime': now,
            'status': 'present',
            'updatedAt': FieldValue.serverTimestamp(),
          });
        } else if (!isInRange && data['checkInTime'] != null) {
          // Left the range - mark check-out if not already done
          await doc.reference.update({
            'checkOutTime': now,
            'status': data['checkOutTime'] == null ? 'present' : data['status'],
            'updatedAt': FieldValue.serverTimestamp(),
          });
        }
      } else if (isInRange) {
        // Create new attendance record
        final record = AttendanceRecord(
          id: '${studentId}_${courseId}_${now.millisecondsSinceEpoch}',
          studentId: studentId,
          courseId: courseId,
          date: now,
          checkInTime: now,
          status: AttendanceStatus.present,
          isVerified: false,
          metadata: {
            'recordedBy': 'bluetooth',
            'deviceInfo': 'mobile',
          },
        );
        
        await markAttendance(record);
      }
      
      // Update the student's last seen in the course
      await _firestore
          .collection('enrollments')
          .doc('${studentId}_$courseId')
          .set({
            'studentId': studentId,
            'courseId': courseId,
            'lastSeen': FieldValue.serverTimestamp(),
            'isInClass': isInRange,
            'lastUpdated': FieldValue.serverTimestamp(),
          }, SetOptions(merge: true));
          
    } catch (e) {
      print('Error handling Bluetooth attendance: $e');
      rethrow;
    }
  }

  // Analytics
  Future<Map<String, dynamic>> getAttendanceStats(String studentId, String courseId) async {
    try {
      final now = DateTime.now();
      final startOfMonth = DateTime(now.year, now.month, 1);
      
      final attendance = await getStudentAttendance(
        studentId,
        courseId: courseId,
        startDate: startOfMonth,
        endDate: now,
      );
      
      final totalClasses = 20; // This should come from course schedule
      final presentDays = attendance
          .where((record) => record.status == AttendanceStatus.present)
          .length;
      
      final attendancePercentage = (presentDays / totalClasses * 100).clamp(0, 100);
      
      return {
        'totalClasses': totalClasses,
        'presentDays': presentDays,
        'absentDays': totalClasses - presentDays,
        'attendancePercentage': attendancePercentage,
        'isAttendanceComplete': attendancePercentage >= 75.0,
      };
    } catch (e) {
      print('Error getting attendance stats: $e');
      rethrow;
    }
  }
}
