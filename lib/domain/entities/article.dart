import 'package:equatable/equatable.dart';

class Article extends Equatable {
  final String title;
  final String? author;
  final String? description;
  final String? content;
  final String? urlToImage;
  final DateTime? publishedAt;
  final String? sourceName;
  final String? url;

  const Article({
    required this.title,
    this.author,
    this.description,
    this.content,
    this.urlToImage,
    this.publishedAt,
    this.sourceName,
    this.url,
  });

  @override
  List<Object?> get props => [title, author, description, content, urlToImage, publishedAt, sourceName, url];
}
