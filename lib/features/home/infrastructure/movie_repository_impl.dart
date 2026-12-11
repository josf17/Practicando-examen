import '../domain/movie.dart';
import '../domain/movie_repository.dart';
import 'remote/movie_api.dart';
class MovieRepositoryImpl implements MovieRepository {
  final MovieApi api;
  const MovieRepositoryImpl({required this.api});
  @override
  Future<List<Movie>> getMovies() async =>
    (await api.getMovies()).map((dto) => dto.toMovie()).toList();
}
