import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
class AppDatabase {
  final String? databasePath;
  Future<Database>? _database;
  AppDatabase({this.databasePath});
  Future<Database> get database => _database ??= _openDatabase();
  Future<Database> _openDatabase() async => openDatabase(
    databasePath ?? join(await getDatabasesPath(), 'easy_movie.db'),
    version: 1,
    onCreate: (db, version) async {
      await db.execute("""CREATE TABLE favorites (
        id INTEGER PRIMARY KEY, title TEXT NOT NULL, poster TEXT NOT NULL,
        director TEXT NOT NULL, year INTEGER NOT NULL, genre TEXT NOT NULL,
        description TEXT NOT NULL, rating REAL NOT NULL)""");
    },
  );
  Future<void> close() async {
    final pending = _database;
    if (pending != null) await (await pending).close();
    _database = null;
  }
}
