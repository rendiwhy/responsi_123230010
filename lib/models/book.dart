class Book {
  final String title;
  final String releaseDate;
  final String cover;
  final String description;
  final int pages;

  Book({
    required this.title,
    required this.releaseDate,
    required this.cover,
    required this.description,
    required this.pages,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      title: json['title'] ?? 'No Title',
      releaseDate: json['releaseDate'] ?? 'Unknown Date',
      cover: json['cover'] ?? '',
      description: json['description'] ?? 'No Description',
      pages: json['pages'] ?? 0,
    );
  }
}
