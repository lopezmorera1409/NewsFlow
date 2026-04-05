import 'article.dart';

/// Top-level response from `/v2/top-headlines`.
class NewsResponse {
  const NewsResponse({
    required this.status,
    this.code,
    this.message,
    this.totalResults = 0,
    this.articles = const [],
  });

  final String status;
  final String? code;
  final String? message;
  final int totalResults;
  final List<Article> articles;

  bool get isOk => status == 'ok';

  factory NewsResponse.fromJson(Map<String, dynamic> json) {
    final status = json['status'] as String? ?? 'error';
    if (status != 'ok') {
      return NewsResponse(
        status: status,
        code: json['code'] as String?,
        message: json['message'] as String?,
      );
    }

    final raw = json['articles'];
    final list = <Article>[];
    if (raw is List<dynamic>) {
      for (final item in raw) {
        if (item is Map<String, dynamic>) {
          list.add(Article.fromJson(item));
        }
      }
    }

    return NewsResponse(
      status: status,
      totalResults: (json['totalResults'] as num?)?.toInt() ?? list.length,
      articles: list,
    );
  }
}
