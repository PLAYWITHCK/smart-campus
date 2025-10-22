import 'package:json_annotation/json_annotation.dart';

part 'student_model.g.dart';

@JsonSerializable()
class StudentProfile {
  final String id;
  final String name;
  final String rollNumber;
  final DateTime birthDate;
  final String? photoUrl;
  final String email;
  final String department;
  final String year;
  final String section;
  final String bluetoothId; // For automatic attendance
  final bool isBluetoothEnabled;
  
  StudentProfile({
    required this.id,
    required this.name,
    required this.rollNumber,
    required this.birthDate,
    this.photoUrl,
    required this.email,
    required this.department,
    required this.year,
    required this.section,
    required this.bluetoothId,
    this.isBluetoothEnabled = true,
  });

  factory StudentProfile.fromJson(Map<String, dynamic> json) => _$StudentProfileFromJson(json);
  Map<String, dynamic> toJson() => _$StudentProfileToJson(this);
  
  // Calculate attendance percentage
  double calculateAttendancePercentage(int present, int total) {
    if (total == 0) return 0.0;
    return (present / total) * 100;
  }
  
  // Check if student has complete attendance (75-80% or more)
  bool hasCompleteAttendance(int present, int total) {
    return calculateAttendancePercentage(present, total) >= 75.0;
  }
}

@JsonSerializable()
class ClassSchedule {
  final String id;
  final String courseName;
  final String courseCode;
  final String teacherName;
  final String roomNumber;
  final DateTime startTime;
  final DateTime endTime;
  final String day; // Monday, Tuesday, etc.
  final String type; // Lecture, Lab, Tutorial
  
  ClassSchedule({
    required this.id,
    required this.courseName,
    required this.courseCode,
    required this.teacherName,
    required this.roomNumber,
    required this.startTime,
    required this.endTime,
    required this.day,
    required this.type,
  });

  factory ClassSchedule.fromJson(Map<String, dynamic> json) => _$ClassScheduleFromJson(json);
  Map<String, dynamic> toJson() => _$ClassScheduleToJson(this);
  
  // Check if class is happening now
  bool isHappeningNow() {
    final now = DateTime.now();
    return now.isAfter(startTime) && now.isBefore(endTime);
  }
  
  // Get duration in minutes
  int getDurationMinutes() {
    return endTime.difference(startTime).inMinutes;
  }
}

@JsonSerializable()
class Event {
  final String id;
  final String title;
  final String description;
  final DateTime date;
  final String? location;
  final String type; // Competition, Seminar, Workshop, etc.
  final bool isRegistered;
  
  Event({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    this.location,
    required this.type,
    this.isRegistered = false,
  });

  factory Event.fromJson(Map<String, dynamic> json) => _$EventFromJson(json);
  Map<String, dynamic> toJson() => _$EventToJson(this);
}

@JsonSerializable()
class AttendanceStats {
  final String courseId;
  final String courseName;
  final int totalClasses;
  final int attendedClasses;
  final int absentClasses;
  final double percentage;
  final bool hasCompleteAttendance;
  
  AttendanceStats({
    required this.courseId,
    required this.courseName,
    required this.totalClasses,
    required this.attendedClasses,
    required this.absentClasses,
    required this.percentage,
    required this.hasCompleteAttendance,
  });

  factory AttendanceStats.fromJson(Map<String, dynamic> json) => _$AttendanceStatsFromJson(json);
  Map<String, dynamic> toJson() => _$AttendanceStatsToJson(this);
}
