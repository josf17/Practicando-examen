import 'dart:convert';
import 'package:easy_movie/features/home/infrastructure/remote/movie_api.dart';
import 'package:easy_movie/features/home/infrastructure/movie_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  test('maps the catalog response to all required movie fields', () async {
    final client = MockClient((request) async {
      expect(request.url, MovieApi.endpoint);
      return http.Response(jsonEncode({'results': [{
        'id': 1, 'title': 'Película', 'poster': 'https://example.com/poster.jpg',
        'director': 'Director', 'year': 2026, 'genre': 'Drama',
        'description': 'Description', 'rating': 8.5,
      }]}), 200, headers: {'content-type': 'application/json; charset=utf-8'});
    });
    final movies = await MovieRepositoryImpl(api: MovieApi(client: client)).getMovies();
    expect(movies, hasLength(1));
    final movie = movies.single;
    expect(movie.id, 1);
    expect(movie.title, 'Película');
    expect(movie.poster, 'https://example.com/poster.jpg');
    expect(movie.director, 'Director');
    expect(movie.year, 2026);
    expect(movie.genre, 'Drama');
    expect(movie.description, 'Description');
    expect(movie.rating, 8.5);
  });
  test('rejects failed catalog responses', () async {
    final api = MovieApi(client: MockClient((_) async => http.Response('', 503)));
    await expectLater(api.getMovies(), throwsException);
  });
}
