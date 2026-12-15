/// One student who offers to tutor a subject (the app's model class).
class Tutor {
  final String id;
  final String name;
  final String subjectCode; // e.g. 'CSCI 4311', used by the filter chips
  final String subjectName;
  final double ratePerHour; // RM per hour
  final String contact; // phone or email
  final String availableDays;
  final bool isFavorite; // Extension E1: true when the user stars this tutor

  const Tutor({
    required this.id,
    required this.name,
    required this.subjectCode,
    required this.subjectName,
    required this.ratePerHour,
    required this.contact,
    required this.availableDays,
    this.isFavorite = false,
  });

  /// Make a copy with one difference (same idea as Course.copyWith in Week 5).
  Tutor copyWith({bool? isFavorite}) => Tutor(
        id: id,
        name: name,
        subjectCode: subjectCode,
        subjectName: subjectName,
        ratePerHour: ratePerHour,
        contact: contact,
        availableDays: availableDays,
        isFavorite: isFavorite ?? this.isFavorite,
      );

  /// Object -> Map, so the list can be saved as JSON text.
  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'subjectCode': subjectCode,
        'subjectName': subjectName,
        'ratePerHour': ratePerHour,
        'contact': contact,
        'availableDays': availableDays,
        'isFavorite': isFavorite,
      };

  /// Map -> Object, used when loading the saved JSON text.
  factory Tutor.fromJson(Map<String, dynamic> j) => Tutor(
        id: j['id'],
        name: j['name'],
        subjectCode: j['subjectCode'],
        subjectName: j['subjectName'] ?? '',
        ratePerHour: (j['ratePerHour'] as num).toDouble(),
        contact: j['contact'],
        availableDays: j['availableDays'] ?? '',
        isFavorite: j['isFavorite'] ?? false,
      );
}
