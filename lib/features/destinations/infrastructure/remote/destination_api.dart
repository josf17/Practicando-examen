import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../domain/destination_repository.dart';
import 'destination_dto.dart';
class DestinationApi {
  static const String defaultEndpoint =
      'https://destinationapp-h4e8dvace3fqffbb.eastus-01.azurewebsites.net/api/destinations';
  final http.Client client;
  final String endpoint;
  const DestinationApi({required this.client, this.endpoint = defaultEndpoint});

  Future<List<DestinationDto>> getDestinations() async {
    final uri = Uri.tryParse(endpoint);
    if (uri == null || !uri.hasAuthority ||
        (uri.scheme != 'https' && uri.scheme != 'http')) {
      throw CatalogConfigurationException();
    }
    // Only one listing request. Detail pages use the same downloaded objects.
    final response = await client.get(uri).timeout(const Duration(seconds: 20));
    if (response.statusCode != 200) {
      throw CatalogServiceException(response.statusCode);
    }
    final rows = _destinationRows(jsonDecode(utf8.decode(response.bodyBytes)));
    return rows.map((row) => DestinationDto.fromJson(row as Map<String, dynamic>)).toList();
  }

  List<dynamic> _destinationRows(Object? payload) {
    if (payload is List) return payload;
    if (payload is Map<String, dynamic>) {
      // Accept an envelope only when its destination collection is unambiguous.
      // Metadata arrays must not be mistaken for the downloaded catalog.
      final collections = payload.values.whereType<List>().where((items) =>
        items.every((item) => item is Map<String, dynamic> &&
          item.containsKey('id') && item.containsKey('title'))).toList();
      if (collections.length == 1) return collections.single;
      throw FormatException(
        'Expected one destination collection; response keys: ${payload.keys.join(', ')}');
    }
    throw const FormatException('Expected a destination list or an object containing it');
  }

}
