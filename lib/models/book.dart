class Book {
  final String id;
  final String title;
  final String author;
  final String thumbnail;
  final String description;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.thumbnail,
    required this.description,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'],
      title: json['volumeInfo']['title'] ?? 'Sans titre',
      author: (json['volumeInfo']['authors'] != null)
          ? json['volumeInfo']['authors'][0]
          : 'Auteur inconnu',
      thumbnail: json['volumeInfo']['imageLinks']?['thumbnail'] ?? '',
      description: json['volumeInfo']['description'] ?? 'Pas de description',
    );
  }
}
