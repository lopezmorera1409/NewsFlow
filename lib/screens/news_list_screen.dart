import 'package:flutter/material.dart';

import '../models/article.dart';
import '../models/news_category.dart';
import '../services/news_api_service.dart';
import '../widgets/animated_page_route.dart';
import '../widgets/article_list_tile.dart';
import '../widgets/error_display.dart';
import '../widgets/loading_view.dart';
import 'news_detail_screen.dart';

class NewsListScreen extends StatefulWidget {
  const NewsListScreen({super.key, required this.category});

  final NewsCategory category;

  @override
  State<NewsListScreen> createState() => _NewsListScreenState();
}

class _NewsListScreenState extends State<NewsListScreen> {
  late final NewsApiService _api;
  late Future<List<Article>> _future;

  @override
  void initState() {
    super.initState();
    _api = NewsApiService();
    _future = _load();
  }

  Future<List<Article>> _load() async {
    final res = await _api.fetchTopHeadlines(widget.category);
    return res.articles;
  }

  void _retry() {
    setState(() {
      _future = _load();
    });
  }

  @override
  void dispose() {
    _api.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category.displayName),
      ),
      body: FutureBuilder<List<Article>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const LoadingView(message: 'Loading headlines…');
          }
          if (snapshot.hasError) {
            return ErrorDisplay(
              message: snapshot.error.toString(),
              onRetry: _retry,
            );
          }
          final items = snapshot.data ?? [];
          if (items.isEmpty) {
            return Center(
              child: Text(
                'No articles for this category right now.',
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
            );
          }
          return RefreshIndicator(
            onRefresh: () async {
              final next = _load();
              setState(() => _future = next);
              await next;
            },
            child: ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: items.length,
              itemBuilder: (context, i) {
                final a = items[i];
                return ArticleListTile(
                  article: a,
                  onTap: () {
                    Navigator.of(context).push(
                      FadeSlidePageRoute<void>(
                        page: NewsDetailScreen(article: a),
                      ),
                    );
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
