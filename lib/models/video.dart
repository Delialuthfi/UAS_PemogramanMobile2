class Video {
  final String id;
  final String title;
  final String description;
  final String videoUrl;
  final String thumbnailUrl;
  final String instructor;
  final List<String> ageCategories;
  final String category;
  final DateTime uploadedDate;
  final int duration; // dalam detik
  final double rating;

  Video({
    required this.id,
    required this.title,
    required this.description,
    required this.videoUrl,
    required this.thumbnailUrl,
    required this.instructor,
    required this.ageCategories,
    required this.category,
    required this.uploadedDate,
    required this.duration,
    required this.rating,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'videoUrl': videoUrl,
      'thumbnailUrl': thumbnailUrl,
      'instructor': instructor,
      'ageCategories': ageCategories,
      'category': category,
      'uploadedDate': uploadedDate.toIso8601String(),
      'duration': duration,
      'rating': rating,
    };
  }

  factory Video.fromMap(Map<String, dynamic> map) {
    return Video(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      videoUrl: map['videoUrl'],
      thumbnailUrl: map['thumbnailUrl'],
      instructor: map['instructor'],
      ageCategories: List<String>.from(map['ageCategories']),
      category: map['category'],
      uploadedDate: DateTime.parse(map['uploadedDate']),
      duration: map['duration'],
      rating: map['rating'].toDouble(),
    );
  }
}
