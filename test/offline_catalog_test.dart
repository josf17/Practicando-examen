import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:travel_app/core/app_database.dart';
import 'package:travel_app/features/destinations/domain/destination_repository.dart';
import 'package:travel_app/features/destinations/infrastructure/destination_repository_impl.dart';
import 'package:travel_app/features/destinations/infrastructure/local/destination_dao.dart';
import 'package:travel_app/features/destinations/infrastructure/remote/destination_api.dart';

// Synthetic test records using the response fields shown in Swagger.
Map<String, dynamic> record(int id) => {
  'id': id, 'posterPath': 'https://example.com/$id.jpg', 'title': 'Destination $id',
  'country': 'Country', 'city': 'City', 'type': 'Nature',
  'bestSeason': 'Spring', 'durationDays': 3, 'priceUSD': 100,
  'rating': 4.5, 'overview': 'Destination description',
  'highlights': ['Mountain', 'Lake'],
};
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;
  late Directory directory;
  late AppDatabase database;
  late DestinationDao dao;
  setUp(() async {
    directory = await Directory.systemTemp.createTemp('travel_app_test');
    database = AppDatabase(databasePath: '${directory.path}/catalog.db');
    dao = DestinationDao(appDatabase: database);
  });
  tearDown(() async { await database.close(); await directory.delete(recursive: true); });
  DestinationRepositoryImpl repository(http.Client client) => DestinationRepositoryImpl(
    api: DestinationApi(client: client, endpoint: 'https://example.com/destinations'), dao: dao);

  test('downloads the full listing once and restores every detail after restart offline', () async {
    var calls = 0;
    final remote = repository(MockClient((request) async {
      calls++;
      expect(request.url.path, '/destinations');
      return http.Response(jsonEncode([record(1), record(2)]), 200);
    }));
    final online = await remote.getDestinations();
    expect(online.fromCache, isFalse);
    expect(calls, 1);
    // No detail was opened before closing the app/database.
    await database.close();
    database = AppDatabase(databasePath: '${directory.path}/catalog.db');
    dao = DestinationDao(appDatabase: database);
    final offline = await repository(MockClient((_) async {
      throw http.ClientException('offline');
    })).getDestinations();
    expect(offline.fromCache, isTrue);
    expect(offline.destinations, hasLength(2));
    final saved = offline.destinations.last;
    expect(saved.id, '2');
    expect(saved.image, 'https://example.com/2.jpg');
    expect(saved.title, 'Destination 2');
    expect(saved.country, 'Country');
    expect(saved.city, 'City');
    expect(saved.type, 'Nature');
    expect(saved.bestSeason, 'Spring');
    expect(saved.duration, '3 días');
    expect(saved.price, '100.00 USD');
    expect(saved.rating, 4.5);
    expect(saved.synopsis, 'Destination description');
    expect(saved.highlights, ['Mountain', 'Lake']);
  });
  test('offline first launch reports that no catalog is available', () async {
    await expectLater(repository(MockClient((_) async {
      throw http.ClientException('offline');
    })).getDestinations(), throwsA(isA<CatalogUnavailableException>()));
  });
  test('invalid response fields are not reported as no Internet', () async {
    await expectLater(repository(MockClient((_) async =>
      http.Response(jsonEncode([{'id': 1}]), 200))).getDestinations(),
      throwsA(isA<CatalogDataException>()));
  });
  test('HTTP errors preserve the service status instead of reporting no Internet', () async {
    await expectLater(repository(MockClient((_) async =>
      http.Response('', 503))).getDestinations(),
      throwsA(isA<CatalogServiceException>().having((error) => error.statusCode, 'statusCode', 503)));
  });
  test('missing endpoint is a configuration problem rather than fake content', () async {
    final missing = DestinationRepositoryImpl(dao: dao,
      api: DestinationApi(client: MockClient((_) async => throw StateError('unexpected request')),
        endpoint: ''));
    await expectLater(missing.getDestinations(), throwsA(isA<CatalogConfigurationException>()));
  });
  test('successful refresh replaces the saved snapshot', () async {
    var records = [record(1), record(2)];
    final remote = repository(MockClient((_) async => http.Response(jsonEncode(records), 200)));
    await remote.getDestinations();
    records = [record(3)];
    await remote.getDestinations();
    expect((await dao.getDestinations())!.map((item) => item.id), ['3']);
  });
  test('a malformed listing leaves the previous full snapshot intact', () async {
    await repository(MockClient((_) async => http.Response(jsonEncode([record(1)]), 200)))
      .getDestinations();
    final result = await repository(MockClient((_) async => http.Response(
      jsonEncode([record(2), {'id': 3}]), 200))).getDestinations();
    expect(result.fromCache, isTrue);
    expect(result.destinations.single.id, '1');
  });
  test('an interrupted database replacement rolls back to the old snapshot', () async {
    final remote = repository(MockClient((_) async => http.Response(jsonEncode([record(1)]), 200)));
    await remote.getDestinations();
    final previous = (await dao.getDestinations())!.single;
    await expectLater(dao.saveDestinations([previous, previous]), throwsA(isA<DatabaseException>()));
    expect((await dao.getDestinations())!.single.id, '1');
  });
}
