import 'package:news_app_clean/core/usecase/usecase.dart';
import 'package:news_app_clean/domain/entities/article.dart';
import 'package:news_app_clean/domain/repositories/news_repository.dart';

class SearchNews implements UseCase<List<Article>, String> {
  final NewsRepository repository;
  SearchNews(this.repository);

  @override
  Future<List<Article>> call(String query) {
    return repository.searchNews(query);
  }
}
