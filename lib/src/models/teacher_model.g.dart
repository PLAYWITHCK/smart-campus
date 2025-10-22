// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'teacher_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TeacherProfile _$TeacherProfileFromJson(Map<String, dynamic> json) =>
    TeacherProfile(
      id: json['id'] as String,
      name: json['name'] as String,
      employeeId: json['employeeId'] as String,
      photoUrl: json['photoUrl'] as String?,
      email: json['email'] as String,
      department: json['department'] as String,
      subjects: (json['subjects'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      designation: json['designation'] as String,
    );

Map<String, dynamic> _$TeacherProfileToJson(TeacherProfile instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'employeeId': instance.employeeId,
      'photoUrl': instance.photoUrl,
      'email': instance.email,
      'department': instance.department,
      'subjects': instance.subjects,
      'designation': instance.designation,
    };

TeacherClass _$TeacherClassFromJson(Map<String, dynamic> json) => TeacherClass(
  id: json['id'] as String,
  courseName: json['courseName'] as String,
  courseCode: json['courseCode'] as String,
  roomNumber: json['roomNumber'] as String,
  startTime: DateTime.parse(json['startTime'] as String),
  endTime: DateTime.parse(json['endTime'] as String),
  day: json['day'] as String,
  enrolledStudents: (json['enrolledStudents'] as num).toInt(),
  presentCount: (json['presentCount'] as num?)?.toInt() ?? 0,
  isActive: json['isActive'] as bool? ?? false,
  isCancelled: json['isCancelled'] as bool? ?? false,
);

Map<String, dynamic> _$TeacherClassToJson(TeacherClass instance) =>
    <String, dynamic>{
      'id': instance.id,
      'courseName': instance.courseName,
      'courseCode': instance.courseCode,
      'roomNumber': instance.roomNumber,
      'startTime': instance.startTime.toIso8601String(),
      'endTime': instance.endTime.toIso8601String(),
      'day': instance.day,
      'enrolledStudents': instance.enrolledStudents,
      'presentCount': instance.presentCount,
      'isActive': instance.isActive,
      'isCancelled': instance.isCancelled,
    };

StudentAttendanceDetail _$StudentAttendanceDetailFromJson(
  Map<String, dynamic> json,
) => StudentAttendanceDetail(
  studentId: json['studentId'] as String,
  studentName: json['studentName'] as String,
  rollNumber: json['rollNumber'] as String,
  isPresent: json['isPresent'] as bool,
  detectedAt: json['detectedAt'] == null
      ? null
      : DateTime.parse(json['detectedAt'] as String),
  isAutoDetected: json['isAutoDetected'] as bool? ?? false,
  status: json['status'] as String,
);

Map<String, dynamic> _$StudentAttendanceDetailToJson(
  StudentAttendanceDetail instance,
) => <String, dynamic>{
  'studentId': instance.studentId,
  'studentName': instance.studentName,
  'rollNumber': instance.rollNumber,
  'isPresent': instance.isPresent,
  'detectedAt': instance.detectedAt?.toIso8601String(),
  'isAutoDetected': instance.isAutoDetected,
  'status': instance.status,
};
