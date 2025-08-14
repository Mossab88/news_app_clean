import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:news_app_clean/core/network/api_config.dart';
import 'package:news_app_clean/data/models/article_model.dart';

class NewsRemoteDataSource {
  final Dio _dio;
  NewsRemoteDataSource(this._dio);

  static const _cacheHeadlinesKey = 'cache_top_headlines';
  static const _cacheSearchPrefix = 'cache_search_';

  Future<List<ArticleModel>> getTopHeadlines({String? country}) async {
    try {
      final response = await _dio.get('/top-headlines', queryParameters: {
        'country': country ?? ApiConfig.country,
        'pageSize': 30,
      });
      final List articles = (response.data['articles'] as List? ?? []);
      final models = articles.map((e) => ArticleModel.fromJson(e)).toList(growable: false);

      // cache
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_cacheHeadlinesKey, jsonEncode(response.data));

      return models;
    } on DioException {
      // fallback to cache
      final prefs = await SharedPreferences.getInstance();
      final cached = prefs.getString(_cacheHeadlinesKey);
      if (cached != null) {
        final data = jsonDecode(cached);
        final List articles = (data['articles'] as List? ?? []);
        return articles.map((e) => ArticleModel.fromJson(e)).toList(growable: false);
      }
      rethrow;
    }
  }

  Future<List<ArticleModel>> searchNews(String query) async {
    final cacheKey = '$_cacheSearchPrefix$query';
    try {
      final response = await _dio.get('/everything', queryParameters: {
        'q': query,
        'pageSize': 30,
        'sortBy': 'publishedAt',
        'language': 'en',
      });
      final List articles = (response.data['articles'] as List? ?? []);
      final models = articles.map((e) => ArticleModel.fromJson(e)).toList(growable: false);

      // cache
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(cacheKey, jsonEncode(response.data));

      return models;
    } on DioException {
      // fallback to cache
      final prefs = await SharedPreferences.getInstance();
      final cached = prefs.getString(cacheKey);
      if (cached != null) {
        final data = jsonDecode(cached);
        final List articles = (data['articles'] as List? ?? []);
        return articles.map((e) => ArticleModel.fromJson(e)).toList(growable: false);
      }
      rethrow;
    }
  }
}
