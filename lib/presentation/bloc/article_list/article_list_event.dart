import 'package:equatable/equatable.dart';

abstract class ArticleListEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadTopHeadlines extends ArticleListEvent {
  final String? country;
  LoadTopHeadlines({this.country});
}
