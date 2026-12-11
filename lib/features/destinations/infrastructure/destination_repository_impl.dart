import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../domain/destination.dart';
import '../domain/destination_catalog.dart';
import '../domain/destination_repository.dart';
import 'remote/destination_api.dart';
import 'local/destination_dao.dart';
class DestinationRepositoryImpl implements DestinationRepository {
  final DestinationApi api;
  final DestinationDao dao;
  const DestinationRepositoryImpl({required this.api, required this.dao});
  @override
  Future<DestinationCatalog> getDestinations() async {
    List<Destination> destinations;
    try {
      destinations = (await api.getDestinations()).map((dto) => dto.toDestination()).toList();
    } catch (error, stackTrace) {
      if (kDebugMode) {
        debugPrint('Destination catalog failed: $error');
        debugPrintStack(stackTrace: stackTrace);
      }
      final cached = await dao.getDestinations();
      if (cached != null) return DestinationCatalog(destinations: cached, fromCache: true);
      if (error is CatalogConfigurationException) rethrow;
      if (error is http.ClientException || error is TimeoutException) {
        throw CatalogUnavailableException();
      }
      if (error is FormatException || error is TypeError) {
        throw CatalogDataException();
      }
      rethrow;
    }
    // A successful download is not reported complete until the whole catalog is saved.
    await dao.saveDestinations(destinations);
    return DestinationCatalog(destinations: destinations, fromCache: false);
  }
}
