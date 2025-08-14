import 'package:equatable/equatable.dart';
import 'package:news_app_clean/domain/entities/article.dart';

class SearchState extends Equatable {
  final bool loading;
  final List<Article> results;
  final String? error;

  const SearchState({required this.loading, required this.results, this.error});

  factory SearchState.initial() => const SearchState(loading: false, results: []);

  SearchState copyWith({bool? loading, List<Article>? results, String? error}) =>
      SearchState(loading: loading ?? this.loading, results: results ?? this.results, error: error);

  @override
  List<Object?> get props => [loading, results, error];
}
