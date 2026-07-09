class Book {
  final String id;
  final String title;
  final String author;
  final String coverUrl;
  final String year;
  final String summary;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.coverUrl,
    required this.year,
    required this.summary,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    String coverId = json['cover_i']?.toString() ?? '';
    String coverUrl = coverId.isNotEmpty
        ? 'https://covers.openlibrary.org/b/id/$coverId-M.jpg'
        : 'https://via.placeholder.com/150';

    List authors = json['author_name'] ?? ['Autor Desconhecido'];

    List sentences = json['first_sentence'] ?? [];
    String summaryText = sentences.isNotEmpty
        ? sentences.first.toString()
        : 'Resumo curto não disponibilizado pela API.';

    return Book(
      id: json['key'] ?? DateTime.now().toString(),
      title: json['title'] ?? 'Sem título',
      author: authors.first.toString(),
      coverUrl: coverUrl,
      year: json['first_publish_year']?.toString() ?? 'N/A',
      summary: summaryText,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'author': author,
      'coverUrl': coverUrl,
      'year': year,
      'summary': summary,
    };
  }

  factory Book.fromMap(Map<String, dynamic> map) {
    return Book(
      id: map['id'],
      title: map['title'],
      author: map['author'],
      coverUrl: map['coverUrl'],
      year: map['year'],
      summary: map['summary'] ?? 'Resumo indisponível.',
    );
  }
}
