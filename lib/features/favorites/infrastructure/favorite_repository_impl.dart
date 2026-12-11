import '../../home/domain/movie.dart';
import '../domain/favorite_repository.dart';
import 'favorite_dao.dart';
class FavoriteRepositoryImpl implements FavoriteRepository {
  final FavoriteDao dao;
  const FavoriteRepositoryImpl({required this.dao});
  @override
  Future<List<Movie>> getFavorites() => dao.getFavorites();
  @override
  Future<void> addFavorite(Movie movie) => dao.addFavorite(movie);
  @override
  Future<void> removeFavorite(int id) => dao.removeFavorite(id);
}
