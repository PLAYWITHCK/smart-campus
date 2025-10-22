import 'package:json_annotation/json_annotation.dart';

part 'teacher_model.g.dart';

@JsonSerializable()
class TeacherProfile {
  final String id;
  final String name;
  final String employeeId;
  final String? photoUrl;
  final String email;
  final String department;
  final List<String> subjects;
  final String designation;
  
  TeacherProfile({
    required this.id,
    required this.name,
    required this.employeeId,
    this.photoUrl,
    required this.email,
    required this.department,
    required this.subjects,
    required this.designation,
  });

  factory TeacherProfile.fromJson(Map<String, dynamic> json) => _$TeacherProfileFromJson(json);
  Map<String, dynamic> toJson() => _$TeacherProfileToJson(this);
}

@JsonSerializable()
class TeacherClass {
  final String id;
  final String courseName;
  final String courseCode;
  final String roomNumber;
  final DateTime startTime;
  final DateTime endTime;
  final String day;
  final int enrolledStudents;
  final int presentCount; // Real-time count via Bluetooth
  final bool isActive; // Class is currently happening
  final bool isCancelled;
  
  TeacherClass({
    required this.id,
    required this.courseName,
    required this.courseCode,
    required this.roomNumber,
    required this.startTime,
    required this.endTime,
    required this.day,
    required this.enrolledStudents,
    this.presentCount = 0,
    this.isActive = false,
    this.isCancelled = false,
  });

  factory TeacherClass.fromJson(Map<String, dynamic> json) => _$TeacherClassFromJson(json);
  Map<String, dynamic> toJson() => _$TeacherClassToJson(this);
  
  // Calculate attendance percentage
  double getAttendancePercentage() {
    if (enrolledStudents == 0) return 0.0;
    return (presentCount / enrolledStudents) * 100;
  }
}

@JsonSerializable()
class StudentAttendanceDetail {
  final String studentId;
  final String studentName;
  final String rollNumber;
  final bool isPresent;
  final DateTime? detectedAt; // Bluetooth detection time
  final bool isAutoDetected;
  final String status; // Present, Absent, Late, Left Early
  
  StudentAttendanceDetail({
    required this.studentId,
    required this.studentName,
    required this.rollNumber,
    required this.isPresent,
    this.detectedAt,
    this.isAutoDetected = false,
    required this.status,
  });

  factory StudentAttendanceDetail.fromJson(Map<String, dynamic> json) => 
      _$StudentAttendanceDetailFromJson(json);
  Map<String, dynamic> toJson() => _$StudentAttendanceDetailToJson(this);
}
