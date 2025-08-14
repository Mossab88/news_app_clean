# News App (Clean Architecture + SOLID)

A Flutter news app demonstrating **Clean Architecture**, **SOLID**, and common design patterns:
- **Repository pattern**
- **Mapper / Factory** to convert DTOs to Entities
- **Singleton** API client (via GetIt) and DI container
- **BLoC** for presentation logic

> Uses the [NewsAPI.org](https://newsapi.org) endpoints (`/v2/top-headlines` and `/v2/everything`). You need an API key.

## Screens
- Home: Top headlines list, pull-to-refresh, search bar
- Details: Full article with image, title, date, description/content

## How to Run
1. Create a Flutter app locally (optional to get platform folders):
   ```bash
   flutter create news_app_clean
   ```
2. Replace the generated `lib/` and `pubspec.yaml` with the ones in this repo (or unzip this project).
3. Add your API key in `lib/core/network/api_config.dart`.
4. Get packages and run:
   ```bash
   flutter pub get
   flutter run
   ```

## Folder Structure (Clean Architecture)
```
lib/
  core/
    di/
      injector.dart
    error/
      failures.dart
    network/
      api_client.dart
      api_config.dart
    usecase/
      usecase.dart
  data/
    datasources/
      news_remote_data_source.dart
    models/
      article_model.dart
    repositories/
      news_repository_impl.dart
  domain/
    entities/
      article.dart
    repositories/
      news_repository.dart
    usecases/
      get_top_headlines.dart
      search_news.dart
  presentation/
    bloc/
      article_list/
        article_list_bloc.dart
        article_list_event.dart
        article_list_state.dart
      search/
        search_bloc.dart
        search_event.dart
        search_state.dart
    pages/
      home_page.dart
      article_detail_page.dart
    widgets/
      article_card.dart
  main.dart
```

## SOLID & Patterns
- **S**: Every file/class has a single responsibility (e.g., `NewsRemoteDataSource` only fetches data).
- **O**: Add new endpoints by creating new use cases without modifying core abstractions.
- **L**: `NewsRepositoryImpl` correctly implements the `NewsRepository` interface and can be swapped.
- **I**: Small interfaces (e.g., `NewsRepository`) avoid “fat” contracts.
- **D**: Presentation depends on **abstractions** (use cases/repository interfaces), injected via GetIt.

**Repository pattern** decouples UI from data.  
**Mapper/Factory**: `ArticleModel` ↔ `Article` via `fromJson()` and `toEntity()` methods.  
**Singleton**: `ApiClient` and DI container (`GetIt.I`) are singletons.

## Offline Caching (Optional)
We cache the last successful JSON response in `SharedPreferences`. If the network fails, the app tries the cached list.

## Commits (Suggested)
- `feat: scaffold clean architecture folders`
- `feat(domain): add Article entity & repository contract`
- `feat(data): models + remote data source + repository impl`
- `feat(core): dio api client + get_it injector`
- `feat(presentation): blocs + ui screens`
- `feat: offline cache fallback`
- `docs: add README with SOLID notes`

## Notes
- Set your NewsAPI key in `api_config.dart`.
- Free NewsAPI sometimes restricts content fields; we gracefully handle missing fields.
