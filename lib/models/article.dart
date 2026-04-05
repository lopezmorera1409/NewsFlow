/// Maps a single article from NewsAPI JSON (`articles[]`).
/// See: https://newsapi.org/docs/endpoints/top-headlines
class Article {
  const Article({
    required this.title,
    this.author,
    this.description,
    this.url,
    this.urlToImage,
    this.publishedAt,
    this.content,
    this.sourceName,
  });

  final String title;
  final String? author;
  final String? description;
  final String? url;
  final String? urlToImage;
  final String? publishedAt;
  final String? content;
  final String? sourceName;

  factory Article.fromJson(Map<String, dynamic> json) {
    final source = json['source'];
    String? sourceName;
    if (source is Map<String, dynamic>) {
      sourceName = source['name'] as String?;
    }

    return Article(
      title: (json['title'] as String?)?.trim() ?? 'Untitled',
      author: json['author'] as String?,
      description: json['description'] as String?,
      url: json['url'] as String?,
      urlToImage: json['urlToImage'] as String?,
      publishedAt: json['publishedAt'] as String?,
      content: json['content'] as String?,
      sourceName: sourceName,
    );
  }
}
