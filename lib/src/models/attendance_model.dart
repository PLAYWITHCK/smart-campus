import 'package:json_annotation/json_annotation.dart';

part 'attendance_model.g.dart';

enum AttendanceStatus { present, absent, late, cancelled }

@JsonSerializable()
class AttendanceRecord {
  final String id;
  final String studentId;
  final String courseId;
  final DateTime date;
  final DateTime? checkInTime;
  final DateTime? checkOutTime;
  final AttendanceStatus status;
  final String? notes;
  final bool isVerified;
  final String? verifiedBy;
  final DateTime? verifiedAt;
  final Map<String, dynamic>? metadata;

  AttendanceRecord({
    required this.id,
    required this.studentId,
    required this.courseId,
    required this.date,
    this.checkInTime,
    this.checkOutTime,
    required this.status,
    this.notes,
    this.isVerified = false,
    this.verifiedBy,
    this.verifiedAt,
    this.metadata,
  });

  factory AttendanceRecord.fromJson(Map<String, dynamic> json) => 
      _$AttendanceRecordFromJson(json);
  
  Map<String, dynamic> toJson() => _$AttendanceRecordToJson(this);

  double get attendanceDurationInHours {
    if (checkInTime == null || checkOutTime == null) return 0.0;
    return checkOutTime!.difference(checkInTime!).inMinutes / 60.0;
  }

  bool get isCompleteAttendance {
    // Consider attendance complete if present for at least 75% of the class duration
    // Assuming a standard 1-hour class for this example
    return attendanceDurationInHours >= 0.75;
  }

  AttendanceRecord copyWith({
    String? id,
    String? studentId,
    String? courseId,
    DateTime? date,
    DateTime? checkInTime,
    DateTime? checkOutTime,
    AttendanceStatus? status,
    String? notes,
    bool? isVerified,
    String? verifiedBy,
    DateTime? verifiedAt,
    Map<String, dynamic>? metadata,
  }) {
    return AttendanceRecord(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      courseId: courseId ?? this.courseId,
      date: date ?? this.date,
      checkInTime: checkInTime ?? this.checkInTime,
      checkOutTime: checkOutTime ?? this.checkOutTime,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      isVerified: isVerified ?? this.isVerified,
      verifiedBy: verifiedBy ?? this.verifiedBy,
      verifiedAt: verifiedAt ?? this.verifiedAt,
      metadata: metadata ?? this.metadata,
    );
  }
}
