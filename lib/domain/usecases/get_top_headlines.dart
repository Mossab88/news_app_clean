import 'package:news_app_clean/core/usecase/usecase.dart';
import 'package:news_app_clean/domain/entities/article.dart';
import 'package:news_app_clean/domain/repositories/news_repository.dart';

class GetTopHeadlines implements UseCase<List<Article>, String?> {
  final NewsRepository repository;
  GetTopHeadlines(this.repository);

  @override
  Future<List<Article>> call(String? country) {
    return repository.getTopHeadlines(country: country ?? 'us');
  }
}
