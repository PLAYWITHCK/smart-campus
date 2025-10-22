// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StudentProfile _$StudentProfileFromJson(Map<String, dynamic> json) =>
    StudentProfile(
      id: json['id'] as String,
      name: json['name'] as String,
      rollNumber: json['rollNumber'] as String,
      birthDate: DateTime.parse(json['birthDate'] as String),
      photoUrl: json['photoUrl'] as String?,
      email: json['email'] as String,
      department: json['department'] as String,
      year: json['year'] as String,
      section: json['section'] as String,
      bluetoothId: json['bluetoothId'] as String,
      isBluetoothEnabled: json['isBluetoothEnabled'] as bool? ?? true,
    );

Map<String, dynamic> _$StudentProfileToJson(StudentProfile instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'rollNumber': instance.rollNumber,
      'birthDate': instance.birthDate.toIso8601String(),
      'photoUrl': instance.photoUrl,
      'email': instance.email,
      'department': instance.department,
      'year': instance.year,
      'section': instance.section,
      'bluetoothId': instance.bluetoothId,
      'isBluetoothEnabled': instance.isBluetoothEnabled,
    };

ClassSchedule _$ClassScheduleFromJson(Map<String, dynamic> json) =>
    ClassSchedule(
      id: json['id'] as String,
      courseName: json['courseName'] as String,
      courseCode: json['courseCode'] as String,
      teacherName: json['teacherName'] as String,
      roomNumber: json['roomNumber'] as String,
      startTime: DateTime.parse(json['startTime'] as String),
      endTime: DateTime.parse(json['endTime'] as String),
      day: json['day'] as String,
      type: json['type'] as String,
    );

Map<String, dynamic> _$ClassScheduleToJson(ClassSchedule instance) =>
    <String, dynamic>{
      'id': instance.id,
      'courseName': instance.courseName,
      'courseCode': instance.courseCode,
      'teacherName': instance.teacherName,
      'roomNumber': instance.roomNumber,
      'startTime': instance.startTime.toIso8601String(),
      'endTime': instance.endTime.toIso8601String(),
      'day': instance.day,
      'type': instance.type,
    };

Event _$EventFromJson(Map<String, dynamic> json) => Event(
  id: json['id'] as String,
  title: json['title'] as String,
  description: json['description'] as String,
  date: DateTime.parse(json['date'] as String),
  location: json['location'] as String?,
  type: json['type'] as String,
  isRegistered: json['isRegistered'] as bool? ?? false,
);

Map<String, dynamic> _$EventToJson(Event instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'date': instance.date.toIso8601String(),
  'location': instance.location,
  'type': instance.type,
  'isRegistered': instance.isRegistered,
};

AttendanceStats _$AttendanceStatsFromJson(Map<String, dynamic> json) =>
    AttendanceStats(
      courseId: json['courseId'] as String,
      courseName: json['courseName'] as String,
      totalClasses: (json['totalClasses'] as num).toInt(),
      attendedClasses: (json['attendedClasses'] as num).toInt(),
      absentClasses: (json['absentClasses'] as num).toInt(),
      percentage: (json['percentage'] as num).toDouble(),
      hasCompleteAttendance: json['hasCompleteAttendance'] as bool,
    );

Map<String, dynamic> _$AttendanceStatsToJson(AttendanceStats instance) =>
    <String, dynamic>{
      'courseId': instance.courseId,
      'courseName': instance.courseName,
      'totalClasses': instance.totalClasses,
      'attendedClasses': instance.attendedClasses,
      'absentClasses': instance.absentClasses,
      'percentage': instance.percentage,
      'hasCompleteAttendance': instance.hasCompleteAttendance,
    };
