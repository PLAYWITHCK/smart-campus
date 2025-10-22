import 'package:json_annotation/json_annotation.dart';

part 'admin_model.g.dart';

@JsonSerializable()
class AdminProfile {
  final String id;
  final String name;
  final String email;
  final String? photoUrl;
  final String collegeName;
  final String designation;
  
  AdminProfile({
    required this.id,
    required this.name,
    required this.email,
    this.photoUrl,
    required this.collegeName,
    required this.designation,
  });

  factory AdminProfile.fromJson(Map<String, dynamic> json) => _$AdminProfileFromJson(json);
  Map<String, dynamic> toJson() => _$AdminProfileToJson(this);
}

@JsonSerializable()
class SystemStats {
  final int totalStudents;
  final int totalTeachers;
  final int totalDepartments;
  final int totalCourses;
  final double overallAttendanceRate;
  final int activeClasses;
  final int todayEvents;
  
  SystemStats({
    required this.totalStudents,
    required this.totalTeachers,
    required this.totalDepartments,
    required this.totalCourses,
    required this.overallAttendanceRate,
    required this.activeClasses,
    required this.todayEvents,
  });

  factory SystemStats.fromJson(Map<String, dynamic> json) => _$SystemStatsFromJson(json);
  Map<String, dynamic> toJson() => _$SystemStatsToJson(this);
}

@JsonSerializable()
class AttendanceReport {
  final String reportId;
  final DateTime generatedAt;
  final String reportType; // Daily, Weekly, Monthly, Custom
  final DateTime startDate;
  final DateTime endDate;
  final List<DepartmentAttendance> departmentData;
  final double overallPercentage;
  
  AttendanceReport({
    required this.reportId,
    required this.generatedAt,
    required this.reportType,
    required this.startDate,
    required this.endDate,
    required this.departmentData,
    required this.overallPercentage,
  });

  factory AttendanceReport.fromJson(Map<String, dynamic> json) => 
      _$AttendanceReportFromJson(json);
  Map<String, dynamic> toJson() => _$AttendanceReportToJson(this);
}

@JsonSerializable()
class DepartmentAttendance {
  final String departmentName;
  final int totalStudents;
  final double attendancePercentage;
  final int studentsWithCompleteAttendance; // >= 75-80%
  
  DepartmentAttendance({
    required this.departmentName,
    required this.totalStudents,
    required this.attendancePercentage,
    required this.studentsWithCompleteAttendance,
  });

  factory DepartmentAttendance.fromJson(Map<String, dynamic> json) => 
      _$DepartmentAttendanceFromJson(json);
  Map<String, dynamic> toJson() => _$DepartmentAttendanceToJson(this);
}

@JsonSerializable()
class Notification {
  final String id;
  final String title;
  final String message;
  final DateTime createdAt;
  final String targetGroup; // All, Students, Teachers, Department
  final String? departmentFilter;
  final bool isRead;
  final String priority; // High, Medium, Low
  
  Notification({
    required this.id,
    required this.title,
    required this.message,
    required this.createdAt,
    required this.targetGroup,
    this.departmentFilter,
    this.isRead = false,
    this.priority = 'Medium',
  });

  factory Notification.fromJson(Map<String, dynamic> json) => 
      _$NotificationFromJson(json);
  Map<String, dynamic> toJson() => _$NotificationToJson(this);
}
