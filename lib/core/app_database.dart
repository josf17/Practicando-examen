import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
class AppDatabase {
  final String? databasePath;
  Future<Database>? _database;
  AppDatabase({this.databasePath});
  Future<Database> get database => _database ??= _openDatabase();
  Future<Database> _openDatabase() async => openDatabase(
    databasePath ?? join(await getDatabasesPath(), 'travel_app.db'),
    version: 1,
    onCreate: (db, version) async {
      await db.execute("""CREATE TABLE destinations (
        id TEXT PRIMARY KEY, position INTEGER NOT NULL,
        image TEXT NOT NULL, title TEXT NOT NULL, country TEXT NOT NULL,
        city TEXT NOT NULL, type TEXT NOT NULL, best_season TEXT NOT NULL,
        duration TEXT NOT NULL, price TEXT NOT NULL, rating REAL NOT NULL,
        synopsis TEXT NOT NULL, highlights TEXT NOT NULL)""");
      await db.execute('CREATE TABLE catalog_state (id INTEGER PRIMARY KEY)');
    },
  );
  Future<void> close() async {
    final pending = _database;
    if (pending != null) await (await pending).close();
    _database = null;
  }
}
