class AvailabilitySlot {
  final String id;
  final String day;
  final String startTime;
  final String endTime;
  final bool available;

  const AvailabilitySlot({
    required this.id,
    required this.day,
    required this.startTime,
    required this.endTime,
    this.available = true,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'day': day,
        'startTime': startTime,
        'endTime': endTime,
        'available': available,
      };

  factory AvailabilitySlot.fromJson(Map<String, dynamic> json) =>
      AvailabilitySlot(
        id: (json['id'] ?? '').toString(),
        day: (json['day'] ?? 'Monday').toString(),
        startTime: (json['startTime'] ?? '10:00').toString(),
        endTime: (json['endTime'] ?? '11:00').toString(),
        available: json['available'] != false,
      );
}
