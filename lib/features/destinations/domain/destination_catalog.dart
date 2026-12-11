import 'destination.dart';
class DestinationCatalog {
  final List<Destination> destinations;
  final bool fromCache;
  DestinationCatalog({required List<Destination> destinations, required this.fromCache})
      : destinations = List.unmodifiable(destinations);
}
