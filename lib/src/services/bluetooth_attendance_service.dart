import 'dart:async';
import 'package:flutter/foundation.dart';

/// Mock Bluetooth attendance service for Windows
/// Simulates automatic attendance detection based on proximity
class BluetoothAttendanceService extends ChangeNotifier {
  // Simulated Bluetooth state
  bool _isEnabled = true;
  bool _isScanning = false;
  final Map<String, StudentProximity> _detectedStudents = {};
  Timer? _scanTimer;
  
  // Classroom configuration
  String? _activeClassroomId;
  DateTime? _classStartTime;
  DateTime? _classEndTime;
  
  // Attendance rules
  static const double minAttendancePercentage = 75.0; // Complete attendance threshold
  static const int minClassDurationMinutes = 40; // Minimum time to be considered present
  
  bool get isEnabled => _isEnabled;
  bool get isScanning => _isScanning;
  String? get activeClassroom => _activeClassroomId;
  
  // Get detected students in current classroom
  List<StudentProximity> get detectedStudents => _detectedStudents.values.toList();
  
  /// Initialize Bluetooth and start monitoring
  Future<bool> initialize() async {
    await Future.delayed(const Duration(milliseconds: 500));
    _isEnabled = true;
    notifyListeners();
    return true;
  }
  
  /// Start classroom session and begin scanning
  Future<void> startClassroomSession({
    required String classroomId,
    required DateTime startTime,
    required DateTime endTime,
  }) async {
    _activeClassroomId = classroomId;
    _classStartTime = startTime;
    _classEndTime = endTime;
    
    await startScanning();
  }
  
  /// Start scanning for student devices
  Future<void> startScanning() async {
    if (!_isEnabled) return;
    
    _isScanning = true;
    notifyListeners();
    
    // Simulate periodic scanning (every 30 seconds)
    _scanTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      _simulateScan();
    });
    
    // Initial scan
    await _simulateScan();
  }
  
  /// Stop scanning
  Future<void> stopScanning() async {
    _scanTimer?.cancel();
    _isScanning = false;
    notifyListeners();
  }
  
  /// Simulate Bluetooth scan and detect students
  Future<void> _simulateScan() async {
    if (!_isEnabled || !_isScanning) return;
    
    await Future.delayed(const Duration(milliseconds: 200));
    
    // Simulate detecting random students (for demo purposes)
    // In production, this would actually scan for Bluetooth devices
    final mockStudentIds = ['STU001', 'STU002', 'STU003', 'STU004', 'STU005'];
    final now = DateTime.now();
    
    for (final studentId in mockStudentIds) {
      // Randomly simulate detection (80% chance)
      if (DateTime.now().millisecond % 5 != 0) {
        _updateStudentProximity(studentId, true, now);
      } else {
        _updateStudentProximity(studentId, false, now);
      }
    }
    
    // Check for students who left early
    _checkForEarlyLeavers();
    
    notifyListeners();
  }
  
  /// Update student proximity status
  void _updateStudentProximity(String studentId, bool inRange, DateTime timestamp) {
    if (inRange) {
      if (!_detectedStudents.containsKey(studentId)) {
        // First detection - mark as present
        _detectedStudents[studentId] = StudentProximity(
          studentId: studentId,
          firstDetectedAt: timestamp,
          lastDetectedAt: timestamp,
          isInRange: true,
          attendanceStatus: AttendanceStatus.present,
        );
      } else {
        // Update last detected time
        _detectedStudents[studentId] = _detectedStudents[studentId]!.copyWith(
          lastDetectedAt: timestamp,
          isInRange: true,
        );
      }
    } else {
      // Student went out of range
      if (_detectedStudents.containsKey(studentId)) {
        final student = _detectedStudents[studentId]!;
        final timeSpent = timestamp.difference(student.firstDetectedAt).inMinutes;
        
        // Check if student left early (before minimum duration)
        if (_classEndTime != null && timestamp.isBefore(_classEndTime!)) {
          if (timeSpent < minClassDurationMinutes) {
            // Cancel attendance if they didn't stay minimum time
            _detectedStudents[studentId] = student.copyWith(
              isInRange: false,
              attendanceStatus: AttendanceStatus.leftEarly,
              leftAt: timestamp,
            );
          } else {
            _detectedStudents[studentId] = student.copyWith(
              isInRange: false,
              leftAt: timestamp,
            );
          }
        }
      }
    }
  }
  
  /// Check for students who left early and update their status
  void _checkForEarlyLeavers() {
    final now = DateTime.now();
    
    _detectedStudents.forEach((key, student) {
      if (student.isInRange) {
        // Check if student has been present for sufficient time
        final timeSpent = now.difference(student.firstDetectedAt).inMinutes;
        
        if (_classEndTime != null && now.isAfter(_classEndTime!)) {
          // Class ended - finalize attendance
          if (timeSpent >= minClassDurationMinutes) {
            _detectedStudents[key] = student.copyWith(
              attendanceStatus: AttendanceStatus.present,
            );
          }
        }
      }
    });
  }
  
  /// End classroom session and calculate final attendance
  Future<Map<String, dynamic>> endClassroomSession() async {
    await stopScanning();
    
    final results = <String, dynamic>{};
    final presentStudents = <String>[];
    final absentStudents = <String>[];
    final leftEarly = <String>[];
    
    _detectedStudents.forEach((key, student) {
      switch (student.attendanceStatus) {
        case AttendanceStatus.present:
          presentStudents.add(key);
          break;
        case AttendanceStatus.leftEarly:
          leftEarly.add(key);
          break;
        case AttendanceStatus.absent:
          absentStudents.add(key);
          break;
      }
    });
    
    results['present'] = presentStudents;
    results['absent'] = absentStudents;
    results['leftEarly'] = leftEarly;
    results['totalDetected'] = _detectedStudents.length;
    
    // Clear session data
    _activeClassroomId = null;
    _classStartTime = null;
    _classEndTime = null;
    _detectedStudents.clear();
    
    notifyListeners();
    
    return results;
  }
  
  /// Calculate if student has complete attendance
  bool hasCompleteAttendance(int presentClasses, int totalClasses) {
    if (totalClasses == 0) return false;
    final percentage = (presentClasses / totalClasses) * 100;
    return percentage >= minAttendancePercentage;
  }
  
  /// Get attendance percentage
  double getAttendancePercentage(int presentClasses, int totalClasses) {
    if (totalClasses == 0) return 0.0;
    return (presentClasses / totalClasses) * 100;
  }
  
  @override
  void dispose() {
    _scanTimer?.cancel();
    super.dispose();
  }
}

/// Represents a student's proximity status
class StudentProximity {
  final String studentId;
  final DateTime firstDetectedAt;
  final DateTime lastDetectedAt;
  final bool isInRange;
  final AttendanceStatus attendanceStatus;
  final DateTime? leftAt;
  
  StudentProximity({
    required this.studentId,
    required this.firstDetectedAt,
    required this.lastDetectedAt,
    required this.isInRange,
    required this.attendanceStatus,
    this.leftAt,
  });
  
  StudentProximity copyWith({
    DateTime? lastDetectedAt,
    bool? isInRange,
    AttendanceStatus? attendanceStatus,
    DateTime? leftAt,
  }) {
    return StudentProximity(
      studentId: studentId,
      firstDetectedAt: firstDetectedAt,
      lastDetectedAt: lastDetectedAt ?? this.lastDetectedAt,
      isInRange: isInRange ?? this.isInRange,
      attendanceStatus: attendanceStatus ?? this.attendanceStatus,
      leftAt: leftAt ?? this.leftAt,
    );
  }
  
  // Calculate time spent in class (minutes)
  int getTimeSpentMinutes() {
    final endTime = leftAt ?? lastDetectedAt;
    return endTime.difference(firstDetectedAt).inMinutes;
  }
}

enum AttendanceStatus {
  present,
  absent,
  leftEarly,
  late,
}
