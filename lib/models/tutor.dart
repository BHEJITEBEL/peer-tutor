/// A student tutor listing. The original assignment fields are retained and
/// additional profile fields support the expanded TutorBoard prototype.
class Tutor {
  final String id;
  final String name;
  final String subjectCode;
  final String subjectName;
  final double ratePerHour;
  final String contact;
  final String availableDays;
  final bool isFavorite;
  final String faculty;
  final String year;
  final String campus;
  final String bio;
  final String teachingMode;
  final int experienceYears;
  final bool isOwnListing;
  final double rating;
  final int reviewCount;

  const Tutor({
    required this.id,
    required this.name,
    required this.subjectCode,
    required this.subjectName,
    required this.ratePerHour,
    required this.contact,
    required this.availableDays,
    this.isFavorite = false,
    this.faculty = 'KICT',
    this.year = 'Year 3',
    this.campus = 'Gombak',
    this.bio = '',
    this.teachingMode = 'Both',
    this.experienceYears = 1,
    this.isOwnListing = false,
    this.rating = 4.9,
    this.reviewCount = 18,
  });

  Tutor copyWith({
    String? name,
    String? subjectCode,
    String? subjectName,
    double? ratePerHour,
    String? contact,
    String? availableDays,
    bool? isFavorite,
    String? faculty,
    String? year,
    String? campus,
    String? bio,
    String? teachingMode,
    int? experienceYears,
    bool? isOwnListing,
    double? rating,
    int? reviewCount,
  }) {
    return Tutor(
      id: id,
      name: name ?? this.name,
      subjectCode: subjectCode ?? this.subjectCode,
      subjectName: subjectName ?? this.subjectName,
      ratePerHour: ratePerHour ?? this.ratePerHour,
      contact: contact ?? this.contact,
      availableDays: availableDays ?? this.availableDays,
      isFavorite: isFavorite ?? this.isFavorite,
      faculty: faculty ?? this.faculty,
      year: year ?? this.year,
      campus: campus ?? this.campus,
      bio: bio ?? this.bio,
      teachingMode: teachingMode ?? this.teachingMode,
      experienceYears: experienceYears ?? this.experienceYears,
      isOwnListing: isOwnListing ?? this.isOwnListing,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'subjectCode': subjectCode,
        'subjectName': subjectName,
        'ratePerHour': ratePerHour,
        'contact': contact,
        'availableDays': availableDays,
        'isFavorite': isFavorite,
        'faculty': faculty,
        'year': year,
        'campus': campus,
        'bio': bio,
        'teachingMode': teachingMode,
        'experienceYears': experienceYears,
        'isOwnListing': isOwnListing,
        'rating': rating,
        'reviewCount': reviewCount,
      };

  factory Tutor.fromJson(Map<String, dynamic> json) => Tutor(
        id: (json['id'] ?? '').toString(),
        name: (json['name'] ?? '').toString(),
        subjectCode: (json['subjectCode'] ?? '').toString(),
        subjectName: (json['subjectName'] ?? '').toString(),
        ratePerHour: (json['ratePerHour'] as num?)?.toDouble() ?? 0,
        contact: (json['contact'] ?? '').toString(),
        availableDays: (json['availableDays'] ?? '').toString(),
        isFavorite: json['isFavorite'] == true,
        faculty: (json['faculty'] ?? 'KICT').toString(),
        year: (json['year'] ?? 'Year 3').toString(),
        campus: (json['campus'] ?? 'Gombak').toString(),
        bio: (json['bio'] ?? '').toString(),
        teachingMode: (json['teachingMode'] ?? 'Both').toString(),
        experienceYears: (json['experienceYears'] as num?)?.toInt() ?? 1,
        isOwnListing: json['isOwnListing'] == true,
        rating: (json['rating'] as num?)?.toDouble() ?? 4.9,
        reviewCount: (json['reviewCount'] as num?)?.toInt() ?? 18,
      );
}
