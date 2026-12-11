import '../domain/movie.dart';
import '../domain/movie_repository.dart';
class GetMoviesUseCase {
  final MovieRepository repository;
  const GetMoviesUseCase({required this.repository});
  Future<List<Movie>> execute() => repository.getMovies();
}
