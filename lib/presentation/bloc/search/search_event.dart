import 'package:equatable/equatable.dart';

abstract class SearchEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class PerformSearch extends SearchEvent {
  final String query;
  PerformSearch(this.query);
}
