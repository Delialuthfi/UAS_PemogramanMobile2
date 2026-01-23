class Article {
  final String id;
  final String title;
  final String description;
  final String content;
  final String author;
  final List<String> ageCategories; // ['0-2', '3-5', '6-10']
  final String category; // 'Kesehatan', 'Emosi', 'Parenting', 'Stimulasi', 'Mindful'
  final DateTime publishedDate;
  final String imageUrl;
  final int readingTime; // dalam menit

  Article({
    required this.id,
    required this.title,
    required this.description,
    required this.content,
    required this.author,
    required this.ageCategories,
    required this.category,
    required this.publishedDate,
    required this.imageUrl,
    required this.readingTime,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'content': content,
      'author': author,
      'ageCategories': ageCategories,
      'category': category,
      'publishedDate': publishedDate.toIso8601String(),
      'imageUrl': imageUrl,
      'readingTime': readingTime,
    };
  }

  factory Article.fromMap(Map<String, dynamic> map) {
    return Article(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      content: map['content'],
      author: map['author'],
      ageCategories: List<String>.from(map['ageCategories']),
      category: map['category'],
      publishedDate: DateTime.parse(map['publishedDate']),
      imageUrl: map['imageUrl'],
      readingTime: map['readingTime'],
    );
  }
}
