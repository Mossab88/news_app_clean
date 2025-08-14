import 'package:equatable/equatable.dart';
import 'package:news_app_clean/domain/entities/article.dart';

class ArticleListState extends Equatable {
  final bool loading;
  final List<Article> articles;
  final String? error;

  const ArticleListState({
    required this.loading,
    required this.articles,
    this.error,
  });

  factory ArticleListState.initial() => const ArticleListState(loading: false, articles: []);

  ArticleListState copyWith({bool? loading, List<Article>? articles, String? error}) =>
      ArticleListState(
        loading: loading ?? this.loading,
        articles: articles ?? this.articles,
        error: error,
      );

  @override
  List<Object?> get props => [loading, articles, error];
}
