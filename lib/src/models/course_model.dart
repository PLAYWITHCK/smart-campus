import 'package:json_annotation/json_annotation.dart';

part 'course_model.g.dart';

@JsonSerializable()
class Course {
  final String id;
  final String code;
  final String name;
  final String? description;
  final String department;
  final int creditHours;
  final List<String> instructors;
  final Map<String, dynamic>? schedule; // e.g., {"monday": {"start": "09:00", "end": "10:30"}, ...}
  final String? room;
  final int maxStudents;
  final List<String> enrolledStudents;
  final bool isActive;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final Map<String, dynamic>? metadata;

  Course({
    required this.id,
    required this.code,
    required this.name,
    this.description,
    required this.department,
    required this.creditHours,
    required this.instructors,
    this.schedule,
    this.room,
    required this.maxStudents,
    this.enrolledStudents = const [],
    this.isActive = true,
    required this.createdAt,
    this.updatedAt,
    this.metadata,
  });

  factory Course.fromJson(Map<String, dynamic> json) => _$CourseFromJson(json);
  Map<String, dynamic> toJson() => _$CourseToJson(this);

  bool get isFull => enrolledStudents.length >= maxStudents;

  Course copyWith({
    String? id,
    String? code,
    String? name,
    String? description,
    String? department,
    int? creditHours,
    List<String>? instructors,
    Map<String, dynamic>? schedule,
    String? room,
    int? maxStudents,
    List<String>? enrolledStudents,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
    Map<String, dynamic>? metadata,
  }) {
    return Course(
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      description: description ?? this.description,
      department: department ?? this.department,
      creditHours: creditHours ?? this.creditHours,
      instructors: instructors ?? this.instructors,
      schedule: schedule ?? this.schedule,
      room: room ?? this.room,
      maxStudents: maxStudents ?? this.maxStudents,
      enrolledStudents: enrolledStudents ?? this.enrolledStudents,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      metadata: metadata ?? this.metadata,
    );
  }
}
