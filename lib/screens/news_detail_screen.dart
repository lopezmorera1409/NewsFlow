import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/article.dart';

class NewsDetailScreen extends StatelessWidget {
  const NewsDetailScreen({super.key, required this.article});

  final Article article;

  Future<void> _openUrl(BuildContext context) async {
    final url = article.url;
    if (url == null || url.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No link available for this article.')),
      );
      return;
    }
    final uri = Uri.tryParse(url);
    if (uri == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid URL.')),
      );
      return;
    }
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open the link.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final imageUrl = article.urlToImage;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Article'),
      ),
      floatingActionButton: article.url != null && article.url!.isNotEmpty
          ? FloatingActionButton.extended(
              onPressed: () => _openUrl(context),
              icon: const Icon(Icons.open_in_new_rounded),
              label: const Text('Open source'),
            )
          : null,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: imageUrl != null && imageUrl.isNotEmpty
                  ? Image.network(
                      imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => _imageFallback(theme),
                    )
                  : _imageFallback(theme),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (article.sourceName != null &&
                      article.sourceName!.isNotEmpty)
                    Text(
                      article.sourceName!,
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  const SizedBox(height: 8),
                  Text(
                    article.title,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (article.publishedAt != null &&
                      article.publishedAt!.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(
                      article.publishedAt!,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                  if (article.description != null &&
                      article.description!.trim().isNotEmpty) ...[
                    const SizedBox(height: 16),
                    Text(
                      article.description!,
                      style: theme.textTheme.titleMedium,
                    ),
                  ],
                  if (article.content != null &&
                      article.content!.trim().isNotEmpty) ...[
                    const SizedBox(height: 16),
                    Text(
                      article.content!,
                      style: theme.textTheme.bodyLarge,
                    ),
                  ] else if (article.description == null ||
                      article.description!.trim().isEmpty) ...[
                    const SizedBox(height: 16),
                    Text(
                      'Full text may be available on the publisher site.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _imageFallback(ThemeData theme) {
    return Container(
      color: theme.colorScheme.surfaceContainerHighest,
      alignment: Alignment.center,
      child: Icon(
        Icons.article_rounded,
        size: 64,
        color: theme.colorScheme.onSurfaceVariant,
      ),
    );
  }
}
