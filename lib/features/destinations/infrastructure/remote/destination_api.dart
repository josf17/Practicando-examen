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
      throw Exception('Destination service returned ${response.statusCode}');
    }
    final json = jsonDecode(utf8.decode(response.bodyBytes));
    // Provisional envelope, to be confirmed when the real API is supplied.
    final rows = json is List ? json : (json as Map<String, dynamic>)['results'] as List;
    return rows.map((row) => DestinationDto.fromJson(row as Map<String, dynamic>)).toList();
  }
}
