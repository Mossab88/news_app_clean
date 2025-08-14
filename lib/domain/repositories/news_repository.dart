import 'package:news_app_clean/domain/entities/article.dart';

abstract interface class NewsRepository {
  Future<List<Article>> getTopHeadlines({String country});
  Future<List<Article>> searchNews(String query);
}
