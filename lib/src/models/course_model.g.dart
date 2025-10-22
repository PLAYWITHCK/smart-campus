// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'course_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Course _$CourseFromJson(Map<String, dynamic> json) => Course(
  id: json['id'] as String,
  code: json['code'] as String,
  name: json['name'] as String,
  description: json['description'] as String?,
  department: json['department'] as String,
  creditHours: (json['creditHours'] as num).toInt(),
  instructors: (json['instructors'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  schedule: json['schedule'] as Map<String, dynamic>?,
  room: json['room'] as String?,
  maxStudents: (json['maxStudents'] as num).toInt(),
  enrolledStudents:
      (json['enrolledStudents'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  isActive: json['isActive'] as bool? ?? true,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  metadata: json['metadata'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$CourseToJson(Course instance) => <String, dynamic>{
  'id': instance.id,
  'code': instance.code,
  'name': instance.name,
  'description': instance.description,
  'department': instance.department,
  'creditHours': instance.creditHours,
  'instructors': instance.instructors,
  'schedule': instance.schedule,
  'room': instance.room,
  'maxStudents': instance.maxStudents,
  'enrolledStudents': instance.enrolledStudents,
  'isActive': instance.isActive,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
  'metadata': instance.metadata,
};
