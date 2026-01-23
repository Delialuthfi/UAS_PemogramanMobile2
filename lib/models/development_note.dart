class DevelopmentNote {
  final String id;
  final String childId;
  final DateTime date;
  final String title;
  final String category; // 'Fisik', 'Emosi', 'Sosial', 'Kognitif', 'Bahasa'
  final String description;
  final String? photoUrl;
  final List<String> tags;
  final int height; // dalam cm
  final int weight; // dalam kg
  final String? notes;

  DevelopmentNote({
    required this.id,
    required this.childId,
    required this.date,
    required this.title,
    required this.category,
    required this.description,
    this.photoUrl,
    required this.tags,
    required this.height,
    required this.weight,
    this.notes,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'childId': childId,
      'date': date.toIso8601String(),
      'title': title,
      'category': category,
      'description': description,
      'photoUrl': photoUrl,
      'tags': tags,
      'height': height,
      'weight': weight,
      'notes': notes,
    };
  }

  factory DevelopmentNote.fromMap(Map<String, dynamic> map) {
    return DevelopmentNote(
      id: map['id'],
      childId: map['childId'],
      date: DateTime.parse(map['date']),
      title: map['title'],
      category: map['category'],
      description: map['description'],
      photoUrl: map['photoUrl'],
      tags: List<String>.from(map['tags']),
      height: map['height'],
      weight: map['weight'],
      notes: map['notes'],
    );
  }
}
