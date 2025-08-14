import 'package:news_app_clean/data/datasources/news_remote_data_source.dart';
import 'package:news_app_clean/domain/entities/article.dart';
import 'package:news_app_clean/domain/repositories/news_repository.dart';

class NewsRepositoryImpl implements NewsRepository {
  final NewsRemoteDataSource remote;
  NewsRepositoryImpl(this.remote);

  @override
  Future<List<Article>> getTopHeadlines({String country = 'us'}) async {
    final models = await remote.getTopHeadlines(country: country);
    return models.map((m) => m.toEntity()).toList(growable: false);
    // LSP: callers depending on NewsRepository can use this impl interchangeably.
  }

  @override
  Future<List<Article>> searchNews(String query) async {
    final models = await remote.searchNews(query);
    return models.map((m) => m.toEntity()).toList(growable: false);
  }
}
