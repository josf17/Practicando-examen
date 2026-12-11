import 'package:flutter/foundation.dart';
import '../domain/movie.dart';
import '../application/get_movies_use_case.dart';
import '../../favorites/application/get_favorites_use_case.dart';
import '../../favorites/application/toggle_favorite_use_case.dart';
class HomeViewModel extends ChangeNotifier {
  final GetMoviesUseCase getMovies;
  final GetFavoritesUseCase getFavorites;
  final ToggleFavoriteUseCase toggleFavorite;
  HomeViewModel({required this.getMovies, required this.getFavorites,
    required this.toggleFavorite});
  List<Movie> movies = [];
  List<Movie> favorites = [];
  bool isLoading = false;
  bool isUpdatingFavorite = false;
  String? movieError;
  String? favoriteError;
  bool isFavorite(int id) => favorites.any((movie) => movie.id == id);
  Future<void> load() async {
    isLoading = true;
    movieError = null;
    favoriteError = null;
    notifyListeners();
    // Favorites remain accessible even when the catalog service is unavailable.
    try { favorites = await getFavorites.execute(); }
    catch (_) { favoriteError = 'No se pudieron cargar los favoritos.'; }
    try { movies = await getMovies.execute(); }
    catch (_) { movieError = 'No se pudieron cargar las películas.'; }
    isLoading = false;
    notifyListeners();
  }
  Future<bool> toggleFavoriteMovie(Movie movie) async {
    if (isUpdatingFavorite) return false;
    isUpdatingFavorite = true;
    notifyListeners();
    try {
      await toggleFavorite.execute(movie, isFavorite: isFavorite(movie.id));
      favorites = await getFavorites.execute();
      favoriteError = null;
      return true;
    } catch (_) {
      return false;
    } finally {
      isUpdatingFavorite = false;
      notifyListeners();
    }
  }
}
