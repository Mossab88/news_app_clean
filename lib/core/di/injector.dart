import 'package:get_it/get_it.dart';
import 'package:news_app_clean/core/network/api_client.dart';
import 'package:news_app_clean/data/datasources/news_remote_data_source.dart';
import 'package:news_app_clean/data/repositories/news_repository_impl.dart';
import 'package:news_app_clean/domain/repositories/news_repository.dart';
import 'package:news_app_clean/domain/usecases/get_top_headlines.dart';
import 'package:news_app_clean/domain/usecases/search_news.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // Core singletons
  sl.registerLazySingleton<ApiClient>(() => ApiClient());

  // Data sources
  sl.registerLazySingleton<NewsRemoteDataSource>(
    () => NewsRemoteDataSource(sl<ApiClient>().dio),
  );

  // Repositories
  sl.registerLazySingleton<NewsRepository>(
    () => NewsRepositoryImpl(sl<NewsRemoteDataSource>()),
  );

  // Use cases
  sl.registerFactory<GetTopHeadlines>(() => GetTopHeadlines(sl<NewsRepository>()));
  sl.registerFactory<SearchNews>(() => SearchNews(sl<NewsRepository>()));
}
