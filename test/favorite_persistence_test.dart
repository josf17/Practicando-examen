import 'dart:io';
import 'package:easy_movie/core/app_database.dart';
import 'package:easy_movie/features/home/domain/movie.dart';
import 'package:easy_movie/features/favorites/infrastructure/favorite_dao.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;
  test('favorites and removals survive database close and reopen', () async {
    final directory = await Directory.systemTemp.createTemp('easy_movie_test');
    final path = '${directory.path}/favorites.db';
    var database = AppDatabase(databasePath: path);
    var dao = FavoriteDao(appDatabase: database);
    const movie = Movie(id: 7, title: 'Movie', poster: 'poster', director: 'Director',
      year: 2026, genre: 'Drama', description: 'Description', rating: 8.5);
    try {
      await dao.addFavorite(movie);
      await database.close();
      database = AppDatabase(databasePath: path);
      dao = FavoriteDao(appDatabase: database);
      final saved = (await dao.getFavorites()).single;
      expect(saved.id, movie.id);
      expect(saved.title, movie.title);
      expect(saved.poster, movie.poster);
      expect(saved.director, movie.director);
      expect(saved.year, movie.year);
      expect(saved.genre, movie.genre);
      expect(saved.description, movie.description);
      expect(saved.rating, movie.rating);
      await dao.removeFavorite(movie.id);
      await database.close();
      database = AppDatabase(databasePath: path);
      expect(await FavoriteDao(appDatabase: database).getFavorites(), isEmpty);
    } finally {
      await database.close();
      await directory.delete(recursive: true);
    }
  });
}
