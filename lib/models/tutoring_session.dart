class TutoringSession {
  final String id;
  final String tutorId;
  final String tutorName;
  final String studentName;
  final String subjectCode;
  final String topic;
  final DateTime dateTime;
  final int durationMinutes;
  final String teachingMode;
  final String location;
  final String status; // pending, confirmed, completed, cancelled, declined
  final double estimatedCost;
  final String notes;
  final bool reviewed;

  const TutoringSession({
    required this.id,
    required this.tutorId,
    required this.tutorName,
    required this.studentName,
    required this.subjectCode,
    required this.topic,
    required this.dateTime,
    required this.durationMinutes,
    required this.teachingMode,
    required this.location,
    required this.status,
    required this.estimatedCost,
    this.notes = '',
    this.reviewed = false,
  });

  TutoringSession copyWith({
    String? status,
    bool? reviewed,
    String? location,
    String? notes,
  }) =>
      TutoringSession(
        id: id,
        tutorId: tutorId,
        tutorName: tutorName,
        studentName: studentName,
        subjectCode: subjectCode,
        topic: topic,
        dateTime: dateTime,
        durationMinutes: durationMinutes,
        teachingMode: teachingMode,
        location: location ?? this.location,
        status: status ?? this.status,
        estimatedCost: estimatedCost,
        notes: notes ?? this.notes,
        reviewed: reviewed ?? this.reviewed,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'tutorId': tutorId,
        'tutorName': tutorName,
        'studentName': studentName,
        'subjectCode': subjectCode,
        'topic': topic,
        'dateTime': dateTime.toIso8601String(),
        'durationMinutes': durationMinutes,
        'teachingMode': teachingMode,
        'location': location,
        'status': status,
        'estimatedCost': estimatedCost,
        'notes': notes,
        'reviewed': reviewed,
      };

  factory TutoringSession.fromJson(Map<String, dynamic> json) {
    final rawDate = DateTime.tryParse((json['dateTime'] ?? '').toString());
    return TutoringSession(
      id: (json['id'] ?? '').toString(),
      tutorId: (json['tutorId'] ?? '').toString(),
      tutorName: (json['tutorName'] ?? '').toString(),
      studentName: (json['studentName'] ?? '').toString(),
      subjectCode: (json['subjectCode'] ?? '').toString(),
      topic: (json['topic'] ?? '').toString(),
      dateTime: rawDate ?? DateTime.now(),
      durationMinutes: (json['durationMinutes'] as num?)?.toInt() ?? 60,
      teachingMode: (json['teachingMode'] ?? 'Face-to-face').toString(),
      location: (json['location'] ?? '').toString(),
      status: (json['status'] ?? 'pending').toString(),
      estimatedCost: (json['estimatedCost'] as num?)?.toDouble() ?? 0,
      notes: (json['notes'] ?? '').toString(),
      reviewed: json['reviewed'] == true,
    );
  }
}
