class Child {
  final String id;
  final String name;
  final int ageCategory; // 0-2, 3-5, 6-10
  final DateTime birthDate;
  final String gender;

  Child({
    required this.id,
    required this.name,
    required this.ageCategory,
    required this.birthDate,
    required this.gender,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'ageCategory': ageCategory,
      'birthDate': birthDate.toIso8601String(),
      'gender': gender,
    };
  }

  factory Child.fromMap(Map<String, dynamic> map) {
    return Child(
      id: map['id'],
      name: map['name'],
      ageCategory: map['ageCategory'],
      birthDate: DateTime.parse(map['birthDate']),
      gender: map['gender'],
    );
  }
}

enum AgeCategory {
  toddler, // 0-2 tahun
  preschool, // 3-5 tahun
  schoolAge // 6-10 tahun
}

extension AgeCategoryExtension on AgeCategory {
  String get label {
    switch (this) {
      case AgeCategory.toddler:
        return '0-2 Tahun';
      case AgeCategory.preschool:
        return '3-5 Tahun';
      case AgeCategory.schoolAge:
        return '6-10 Tahun';
    }
  }

  String get description {
    switch (this) {
      case AgeCategory.toddler:
        return 'Bayi dan Balita';
      case AgeCategory.preschool:
        return 'Usia Pra-Sekolah';
      case AgeCategory.schoolAge:
        return 'Usia Sekolah Dasar';
    }
  }
}
