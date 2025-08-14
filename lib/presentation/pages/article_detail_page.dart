import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:news_app_clean/domain/entities/article.dart';

class ArticleDetailPage extends StatelessWidget {
  final Article article;
  const ArticleDetailPage({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final date = article.publishedAt != null
        ? DateFormat.yMMMMd().add_jm().format(article.publishedAt!.toLocal())
        : null;

    return Scaffold(
      appBar: AppBar(title: const Text('Article')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (article.urlToImage != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: CachedNetworkImage(
                imageUrl: article.urlToImage!,
                height: 220,
                fit: BoxFit.cover,
              ),
            ),
          const SizedBox(height: 16),
          Text(article.title, style: Theme.of(context).textTheme.headlineSmall),
          if (date != null) ...[
            const SizedBox(height: 8),
            Text(date, style: Theme.of(context).textTheme.bodySmall),
          ],
          if (article.author != null) ...[
            const SizedBox(height: 8),
            Text('By ${article.author!}', style: Theme.of(context).textTheme.bodySmall),
          ],
          const SizedBox(height: 16),
          if (article.description != null)
            Text(article.description!, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          if (article.content != null) Text(article.content!),
          const SizedBox(height: 24),
          if (article.url != null)
            TextButton.icon(
              onPressed: () => {}, // could launch URL with url_launcher (omitted to keep deps light)
              icon: const Icon(Icons.open_in_new),
              label: const Text('Open original'),
            ),
        ],
      ),
    );
  }
}
