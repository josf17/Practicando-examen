import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'app_database.dart';
import '../features/home/domain/movie_repository.dart';
import '../features/home/infrastructure/movie_repository_impl.dart';
import '../features/home/infrastructure/remote/movie_api.dart';
import '../features/home/application/get_movies_use_case.dart';
import '../features/home/presentation/home_view_model.dart';
import '../features/favorites/domain/favorite_repository.dart';
import '../features/favorites/infrastructure/favorite_dao.dart';
import '../features/favorites/infrastructure/favorite_repository_impl.dart';
import '../features/favorites/application/get_favorites_use_case.dart';
import '../features/favorites/application/toggle_favorite_use_case.dart';
final getIt = GetIt.instance;
void setupDependencies() {
  getIt.registerLazySingleton<http.Client>(() => http.Client());
  getIt.registerLazySingleton<AppDatabase>(() => AppDatabase());
  getIt.registerLazySingleton<FavoriteDao>(() => FavoriteDao(appDatabase: getIt()));
  getIt.registerLazySingleton<FavoriteRepository>(() => FavoriteRepositoryImpl(dao: getIt()));
  getIt.registerLazySingleton<GetFavoritesUseCase>(() => GetFavoritesUseCase(repository: getIt()));
  getIt.registerLazySingleton<ToggleFavoriteUseCase>(() => ToggleFavoriteUseCase(repository: getIt()));
  getIt.registerLazySingleton<MovieApi>(() => MovieApi(client: getIt()));
  getIt.registerLazySingleton<MovieRepository>(() => MovieRepositoryImpl(api: getIt()));
  getIt.registerLazySingleton<GetMoviesUseCase>(() => GetMoviesUseCase(repository: getIt()));
  getIt.registerLazySingleton<HomeViewModel>(() => HomeViewModel(
    getMovies: getIt(), getFavorites: getIt(), toggleFavorite: getIt()));
}
