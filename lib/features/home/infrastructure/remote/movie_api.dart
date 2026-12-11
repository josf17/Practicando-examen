import 'dart:convert';
import 'package:http/http.dart' as http;
import 'movie_dto.dart';
class MovieApi {
  final http.Client client;
  MovieApi({required this.client});
  static final Uri endpoint = Uri.parse(
    'https://movieapp-buckehh3b8d9b0b3.eastus-01.azurewebsites.net/api/movies');
  Future<List<MovieDto>> getMovies() async {
    final response = await client.get(endpoint).timeout(const Duration(seconds: 20));
    if (response.statusCode != 200) {
      throw Exception('Failed to load movies (${response.statusCode})');
    }
    final data = jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
    return (data['results'] as List)
        .map((item) => MovieDto.fromJson(item as Map<String, dynamic>)).toList();
  }
}
