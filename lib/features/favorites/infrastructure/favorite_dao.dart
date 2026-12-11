import 'package:sqflite/sqflite.dart';
import '../../../core/app_database.dart';
import '../../home/domain/movie.dart';
class FavoriteDao {
  final AppDatabase appDatabase;
  const FavoriteDao({required this.appDatabase});
  Future<List<Movie>> getFavorites() async {
    final db = await appDatabase.database;
    final rows = await db.query('favorites', orderBy: 'title COLLATE NOCASE');
    return rows.map((row) => Movie(
      id: row['id'] as int, title: row['title'] as String,
      poster: row['poster'] as String, director: row['director'] as String,
      year: row['year'] as int, genre: row['genre'] as String,
      description: row['description'] as String,
      rating: (row['rating'] as num).toDouble(),
    )).toList();
  }
  Future<void> addFavorite(Movie movie) async {
    final db = await appDatabase.database;
    await db.insert('favorites', {
      'id': movie.id, 'title': movie.title, 'poster': movie.poster,
      'director': movie.director, 'year': movie.year, 'genre': movie.genre,
      'description': movie.description, 'rating': movie.rating,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }
  Future<void> removeFavorite(int id) async {
    final db = await appDatabase.database;
    await db.delete('favorites', where: 'id = ?', whereArgs: [id]);
  }
}
