import 'destination_catalog.dart';
abstract class DestinationRepository {
  Future<DestinationCatalog> getDestinations();
}
class CatalogUnavailableException implements Exception {}
class CatalogConfigurationException implements Exception {}
