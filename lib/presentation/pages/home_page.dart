import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app_clean/core/di/injector.dart';
import 'package:news_app_clean/domain/usecases/get_top_headlines.dart';
import 'package:news_app_clean/domain/usecases/search_news.dart';
import 'package:news_app_clean/presentation/bloc/article_list/article_list_bloc.dart';
import 'package:news_app_clean/presentation/bloc/article_list/article_list_event.dart';
import 'package:news_app_clean/presentation/bloc/article_list/article_list_state.dart';
import 'package:news_app_clean/presentation/bloc/search/search_bloc.dart';
import 'package:news_app_clean/presentation/bloc/search/search_event.dart';
import 'package:news_app_clean/presentation/bloc/search/search_state.dart';
import 'package:news_app_clean/presentation/widgets/article_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<ArticleListBloc>().add(LoadTopHeadlines());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('News'),
        centerTitle: true,
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          context.read<ArticleListBloc>().add(LoadTopHeadlines());
        },
        child: ListView(
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _searchCtrl,
                      decoration: const InputDecoration(
                        hintText: 'Search news...',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.search),
                      ),
                      onSubmitted: (q) {
                        if (q.trim().isEmpty) return;
                        context.read<SearchBloc>().add(PerformSearch(q));
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () {
                      final q = _searchCtrl.text;
                      if (q.trim().isEmpty) return;
                      context.read<SearchBloc>().add(PerformSearch(q));
                    },
                    child: const Text('Go'),
                  ),
                ],
              ),
            ),
            BlocConsumer<SearchBloc, SearchState>(
              listener: (context, state) {},
              builder: (context, state) {
                if (state.loading) {
                  return const Padding(
                    padding: EdgeInsets.only(top: 40),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                if (state.error != null) {
                  return Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(state.error!, style: const TextStyle(color: Colors.red)),
                  );
                }
                if (state.results.isNotEmpty) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        child: Text('Search Results', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      ),
                      ...state.results.map((a) => ArticleCard(article: a)),
                      const Divider(thickness: 1),
                    ],
                  );
                }
                return const SizedBox.shrink();
              },
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: const [
                  Text('Headlines', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            BlocBuilder<ArticleListBloc, ArticleListState>(
              builder: (context, state) {
                if (state.loading) {
                  return const Padding(
                    padding: EdgeInsets.only(top: 80),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                if (state.error != null) {
                  return Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(state.error!, style: const TextStyle(color: Colors.red)),
                  );
                }
                return Column(children: state.articles.map((a) => ArticleCard(article: a)).toList());
              },
            ),
          ],
        ),
      ),
    );
  }
}

class HomeScope extends StatelessWidget {
  const HomeScope({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ArticleListBloc(sl<GetTopHeadlines>())),
        BlocProvider(create: (_) => SearchBloc(sl<SearchNews>())),
      ],
      child: child,
    );
  }
}
