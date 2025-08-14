import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app_clean/domain/usecases/search_news.dart';
import 'package:news_app_clean/presentation/bloc/search/search_event.dart';
import 'package:news_app_clean/presentation/bloc/search/search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final SearchNews searchNews;
  SearchBloc(this.searchNews) : super(SearchState.initial()) {
    on<PerformSearch>((event, emit) async {
      if (event.query.trim().isEmpty) return;
      emit(state.copyWith(loading: true, error: null));
      try {
        final results = await searchNews(event.query);
        emit(state.copyWith(loading: false, results: results));
      } catch (e) {
        emit(state.copyWith(loading: false, error: 'Search failed.'));
      }
    });
  }
}
