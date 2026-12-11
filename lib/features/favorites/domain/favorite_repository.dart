import '../../home/domain/movie.dart';
abstract class FavoriteRepository {
  Future<List<Movie>> getFavorites();
  Future<void> addFavorite(Movie movie);
  Future<void> removeFavorite(int id);
}
