// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminProfile _$AdminProfileFromJson(Map<String, dynamic> json) => AdminProfile(
  id: json['id'] as String,
  name: json['name'] as String,
  email: json['email'] as String,
  photoUrl: json['photoUrl'] as String?,
  collegeName: json['collegeName'] as String,
  designation: json['designation'] as String,
);

Map<String, dynamic> _$AdminProfileToJson(AdminProfile instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'photoUrl': instance.photoUrl,
      'collegeName': instance.collegeName,
      'designation': instance.designation,
    };

SystemStats _$SystemStatsFromJson(Map<String, dynamic> json) => SystemStats(
  totalStudents: (json['totalStudents'] as num).toInt(),
  totalTeachers: (json['totalTeachers'] as num).toInt(),
  totalDepartments: (json['totalDepartments'] as num).toInt(),
  totalCourses: (json['totalCourses'] as num).toInt(),
  overallAttendanceRate: (json['overallAttendanceRate'] as num).toDouble(),
  activeClasses: (json['activeClasses'] as num).toInt(),
  todayEvents: (json['todayEvents'] as num).toInt(),
);

Map<String, dynamic> _$SystemStatsToJson(SystemStats instance) =>
    <String, dynamic>{
      'totalStudents': instance.totalStudents,
      'totalTeachers': instance.totalTeachers,
      'totalDepartments': instance.totalDepartments,
      'totalCourses': instance.totalCourses,
      'overallAttendanceRate': instance.overallAttendanceRate,
      'activeClasses': instance.activeClasses,
      'todayEvents': instance.todayEvents,
    };

AttendanceReport _$AttendanceReportFromJson(Map<String, dynamic> json) =>
    AttendanceReport(
      reportId: json['reportId'] as String,
      generatedAt: DateTime.parse(json['generatedAt'] as String),
      reportType: json['reportType'] as String,
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: DateTime.parse(json['endDate'] as String),
      departmentData: (json['departmentData'] as List<dynamic>)
          .map((e) => DepartmentAttendance.fromJson(e as Map<String, dynamic>))
          .toList(),
      overallPercentage: (json['overallPercentage'] as num).toDouble(),
    );

Map<String, dynamic> _$AttendanceReportToJson(AttendanceReport instance) =>
    <String, dynamic>{
      'reportId': instance.reportId,
      'generatedAt': instance.generatedAt.toIso8601String(),
      'reportType': instance.reportType,
      'startDate': instance.startDate.toIso8601String(),
      'endDate': instance.endDate.toIso8601String(),
      'departmentData': instance.departmentData,
      'overallPercentage': instance.overallPercentage,
    };

DepartmentAttendance _$DepartmentAttendanceFromJson(
  Map<String, dynamic> json,
) => DepartmentAttendance(
  departmentName: json['departmentName'] as String,
  totalStudents: (json['totalStudents'] as num).toInt(),
  attendancePercentage: (json['attendancePercentage'] as num).toDouble(),
  studentsWithCompleteAttendance:
      (json['studentsWithCompleteAttendance'] as num).toInt(),
);

Map<String, dynamic> _$DepartmentAttendanceToJson(
  DepartmentAttendance instance,
) => <String, dynamic>{
  'departmentName': instance.departmentName,
  'totalStudents': instance.totalStudents,
  'attendancePercentage': instance.attendancePercentage,
  'studentsWithCompleteAttendance': instance.studentsWithCompleteAttendance,
};

Notification _$NotificationFromJson(Map<String, dynamic> json) => Notification(
  id: json['id'] as String,
  title: json['title'] as String,
  message: json['message'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  targetGroup: json['targetGroup'] as String,
  departmentFilter: json['departmentFilter'] as String?,
  isRead: json['isRead'] as bool? ?? false,
  priority: json['priority'] as String? ?? 'Medium',
);

Map<String, dynamic> _$NotificationToJson(Notification instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'message': instance.message,
      'createdAt': instance.createdAt.toIso8601String(),
      'targetGroup': instance.targetGroup,
      'departmentFilter': instance.departmentFilter,
      'isRead': instance.isRead,
      'priority': instance.priority,
    };
