import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/news_api_credentials.dart';
import '../models/news_category.dart';
import '../models/news_response.dart';

/// From `flutter run --dart-define=NEWS_API_KEY=...` (preferred for CI / public repos).
const String _kApiKeyFromDefine =
    String.fromEnvironment('NEWS_API_KEY', defaultValue: '');

String _resolvedApiKey() {
  final fromDefine = _kApiKeyFromDefine.trim();
  if (fromDefine.isNotEmpty) return fromDefine;
  return kLocalNewsApiKey.trim();
}

/// Default country for category headlines (NewsAPI pairs category with country in examples).
const String _kDefaultCountry = String.fromEnvironment('NEWS_COUNTRY', defaultValue: 'us');

class NewsApiService {
  NewsApiService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  static const String _base = 'https://newsapi.org/v2/top-headlines';

  /// Returns parsed [NewsResponse] or throws [NewsApiException] / [FormatException].
  Future<NewsResponse> fetchTopHeadlines(NewsCategory category) async {
    final key = _resolvedApiKey();
    if (key.isEmpty) {
      throw const NewsApiException(
        'Missing API key. Set kLocalNewsApiKey in lib/config/news_api_credentials.dart '
        'or run with: flutter run -d chrome --dart-define=NEWS_API_KEY=your_key',
      );
    }

    final uri = Uri.parse(_base).replace(
      queryParameters: <String, String>{
        'country': _kDefaultCountry,
        'category': category.apiValue,
        'pageSize': '30',
        'apiKey': key,
      },
    );

    final response = await _client.get(uri).timeout(
          const Duration(seconds: 20),
          onTimeout: () => throw const NewsApiException('Request timed out.'),
        );

    if (response.statusCode != 200) {
      throw NewsApiException(
        'HTTP ${response.statusCode}',
        body: response.body.isNotEmpty ? response.body : null,
      );
    }

    final dynamic decoded = jsonDecode(response.body);
    if (decoded is! Map<String, dynamic>) {
      throw const NewsApiException('Invalid JSON: expected an object.');
    }

    final parsed = NewsResponse.fromJson(decoded);
    if (!parsed.isOk) {
      throw NewsApiException(
        parsed.message ?? 'NewsAPI error',
        code: parsed.code,
      );
    }

    return parsed;
  }

  void dispose() {
    _client.close();
  }
}

class NewsApiException implements Exception {
  const NewsApiException(this.message, {this.code, this.body});

  final String message;
  final String? code;
  final String? body;

  @override
  String toString() => 'NewsApiException: $message';
}
