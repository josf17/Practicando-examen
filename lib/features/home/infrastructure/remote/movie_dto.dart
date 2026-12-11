import '../../domain/movie.dart';
class MovieDto {
  final Map<String, dynamic> data;
  const MovieDto(this.data);
  factory MovieDto.fromJson(Map<String, dynamic> json) => MovieDto(json);
  Movie toMovie() => Movie(
    id: (data['id'] as num).toInt(),
    title: data['title'] as String,
    poster: data['poster'] as String,
    director: data['director'] as String,
    year: int.parse(data['year'].toString()),
    genre: data['genre'] as String,
    description: data['description'] as String,
    rating: (data['rating'] as num).toDouble(),
  );
}
