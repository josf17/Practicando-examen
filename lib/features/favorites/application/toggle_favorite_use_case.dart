import '../../home/domain/movie.dart';
import '../domain/favorite_repository.dart';
class ToggleFavoriteUseCase {
  final FavoriteRepository repository;
  const ToggleFavoriteUseCase({required this.repository});
  Future<void> execute(Movie movie, {required bool isFavorite}) =>
    isFavorite ? repository.removeFavorite(movie.id) : repository.addFavorite(movie);
}
