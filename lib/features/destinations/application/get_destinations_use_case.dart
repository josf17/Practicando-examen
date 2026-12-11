import '../domain/destination_catalog.dart';
import '../domain/destination_repository.dart';
class GetDestinationsUseCase {
  final DestinationRepository repository;
  const GetDestinationsUseCase({required this.repository});
  Future<DestinationCatalog> execute() => repository.getDestinations();
}
