import 'package:news_app_clean/domain/entities/article.dart';

class ArticleModel {
  final String title;
  final String? author;
  final String? description;
  final String? content;
  final String? urlToImage;
  final DateTime? publishedAt;
  final String? sourceName;
  final String? url;

  ArticleModel({
    required this.title,
    this.author,
    this.description,
    this.content,
    this.urlToImage,
    this.publishedAt,
    this.sourceName,
    this.url,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    final source = json['source'] as Map<String, dynamic>?;
    return ArticleModel(
      title: (json['title'] ?? '') as String,
      author: json['author'] as String?,
      description: json['description'] as String?,
      content: json['content'] as String?,
      urlToImage: json['urlToImage'] as String?,
      publishedAt: json['publishedAt'] != null ? DateTime.tryParse(json['publishedAt']) : null,
      sourceName: source != null ? source['name'] as String? : null,
      url: json['url'] as String?,
    );
  }

  Article toEntity() => Article(
    title: title,
    author: author,
    description: description,
    content: content,
    urlToImage: urlToImage,
    publishedAt: publishedAt,
    sourceName: sourceName,
    url: url,
  );
}
