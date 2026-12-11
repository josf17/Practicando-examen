import 'dart:convert';
import 'package:sqflite/sqflite.dart';
import '../../../../core/app_database.dart';
import '../../domain/destination.dart';
class DestinationDao {
  final AppDatabase appDatabase;
  const DestinationDao({required this.appDatabase});
  Future<List<Destination>?> getDestinations() async {
    final db = await appDatabase.database;
    return db.transaction((transaction) async {
      if ((await transaction.query('catalog_state')).isEmpty) return null;
      final rows = await transaction.query('destinations', orderBy: 'position');
      return rows.map((row) => Destination(
        id: row['id'] as String, image: row['image'] as String,
        title: row['title'] as String, country: row['country'] as String,
        city: row['city'] as String, type: row['type'] as String,
        bestSeason: row['best_season'] as String, duration: row['duration'] as String,
        price: row['price'] as String, rating: (row['rating'] as num).toDouble(),
        synopsis: row['synopsis'] as String,
        highlights: (jsonDecode(row['highlights'] as String) as List).cast<String>(),
      )).toList();
    });
  }
  Future<void> saveDestinations(List<Destination> destinations) async {
    final db = await appDatabase.database;
    // Replace the snapshot atomically; an interrupted refresh keeps the old catalog.
    await db.transaction((transaction) async {
      await transaction.delete('destinations');
      for (var index = 0; index < destinations.length; index++) {
        final destination = destinations[index];
        await transaction.insert('destinations', {
          'id': destination.id, 'position': index, 'image': destination.image,
          'title': destination.title, 'country': destination.country,
          'city': destination.city, 'type': destination.type,
          'best_season': destination.bestSeason, 'duration': destination.duration,
          'price': destination.price, 'rating': destination.rating,
          'synopsis': destination.synopsis, 'highlights': jsonEncode(destination.highlights),
        });
      }
      await transaction.insert('catalog_state', {'id': 1},
        conflictAlgorithm: ConflictAlgorithm.replace);
    });
  }
}
