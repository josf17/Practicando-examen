import 'destination_catalog.dart';
abstract class DestinationRepository {
  Future<DestinationCatalog> getDestinations();
}
class CatalogUnavailableException implements Exception {}
class CatalogConfigurationException implements Exception {}

class CatalogDataException implements Exception {}
class CatalogServiceException implements Exception {
  final int statusCode;
  const CatalogServiceException(this.statusCode);
  @override
  String toString() => 'Destination service returned HTTP $statusCode';
}
