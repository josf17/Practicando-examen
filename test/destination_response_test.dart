import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:travel_app/features/destinations/infrastructure/remote/destination_api.dart';

Map<String, dynamic> destinationRecord() => {
  'id': 1, 'title': 'Punta Cana Blue', 'country': 'Dominican Republic',
  'city': 'Punta Cana', 'type': 'beach', 'posterPath': 'https://example.com/poster.png',
  'rating': 4.7, 'priceUSD': 720, 'durationDays': 4, 'bestSeason': 'Dec-Apr',
  'tags': ['All Inclusive', 'Couples', 'Spa'],
  'overview': 'Warm turquoise waters, palm-lined beaches, and resort amenities.',
  'highlights': ['Private beach club', 'Evening shows', 'Water activities'],
};
DestinationApi apiFor(Object? payload) => DestinationApi(client: MockClient((request) async {
  expect(request.url.toString(), DestinationApi.defaultEndpoint);
  expect(request.url.query, isEmpty);
  return http.Response(jsonEncode(payload), 200);
}));

void main() {
  test('reads an object envelope without casting the object itself to List', () async {
    final api = apiFor({'results': [destinationRecord()], 'total': 1});
    final destinations = await api.getDestinations();
    final destination = destinations.single.toDestination();
    expect(destination.title, 'Punta Cana Blue');
    expect(destination.image, 'https://example.com/poster.png');
    expect(destination.duration, '4 días');
    expect(destination.price, '720.00 USD');
    expect(destination.rating, 4.7);
    expect(destination.synopsis, destinationRecord()['overview']);
    expect(destination.highlights, destinationRecord()['highlights']);
  });
  test('also accepts a direct list', () async {
    final destinations = await apiFor([destinationRecord()]).getDestinations();
    expect(destinations.single.id, 1);
  });
  test('recognizes the destination collection without confusing metadata arrays', () async {
    final destinations = await apiFor({
      'destinations': [destinationRecord()], 'types': ['beach', 'city'],
    }).getDestinations();
    expect(destinations.single.title, 'Punta Cana Blue');
  });
  test('accepts an empty collection inside an envelope', () async {
    expect(await apiFor({'results': [], 'total': 0}).getDestinations(), isEmpty);
  });
  test('rejects an ambiguous envelope instead of selecting arbitrary data', () async {
    await expectLater(apiFor({
      'first': [destinationRecord()], 'second': [destinationRecord()],
    }).getDestinations(), throwsFormatException);
  });
  test('does not convert a response without a catalog to an empty success', () async {
    await expectLater(apiFor({'message': 'Unexpected response'}).getDestinations(),
      throwsFormatException);
  });
}
