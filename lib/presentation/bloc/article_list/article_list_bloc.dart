import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app_clean/domain/usecases/get_top_headlines.dart';
import 'package:news_app_clean/presentation/bloc/article_list/article_list_event.dart';
import 'package:news_app_clean/presentation/bloc/article_list/article_list_state.dart';

class ArticleListBloc extends Bloc<ArticleListEvent, ArticleListState> {
  final GetTopHeadlines getTopHeadlines;

  ArticleListBloc(this.getTopHeadlines) : super(ArticleListState.initial()) {
    on<LoadTopHeadlines>((event, emit) async {
      emit(state.copyWith(loading: true, error: null));
      try {
        final articles = await getTopHeadlines(event.country);
        emit(state.copyWith(loading: false, articles: articles));
      } catch (e) {
        emit(state.copyWith(loading: false, error: 'Failed to load news.'));
      }
    });
  }
}
