import '../../home/domain/movie.dart';
import '../domain/favorite_repository.dart';
class GetFavoritesUseCase {
  final FavoriteRepository repository;
  const GetFavoritesUseCase({required this.repository});
  Future<List<Movie>> execute() => repository.getFavorites();
}
