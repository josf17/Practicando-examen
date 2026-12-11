import 'package:flutter/foundation.dart';
import '../domain/destination.dart';
import '../domain/destination_repository.dart';
import '../application/get_destinations_use_case.dart';
class DestinationViewModel extends ChangeNotifier {
  final GetDestinationsUseCase getDestinations;
  DestinationViewModel({required this.getDestinations});
  List<Destination> destinations = [];
  bool isLoading = false;
  bool fromCache = false;
  String? errorMessage;
  Future<void> load() async {
    if (isLoading) return;
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      final catalog = await getDestinations.execute();
      destinations = catalog.destinations;
      fromCache = catalog.fromCache;
    } on CatalogConfigurationException {
      errorMessage = 'El servicio de destinos aún no está configurado.';
    } on CatalogUnavailableException {
      errorMessage = 'Se necesita acceso a Internet para cargar los destinos por primera vez.';
    } on CatalogDataException {
      errorMessage = 'El servicio devolvió datos de destinos con un formato inesperado.';
    } on CatalogServiceException {
      errorMessage = 'El servicio de destinos no está disponible. Intenta nuevamente.';
    } catch (error, stackTrace) {
      if (kDebugMode) {
        debugPrint('Destination loading or storage failed: $error');
        debugPrintStack(stackTrace: stackTrace);
      }
      errorMessage = 'No se pudieron cargar o guardar los destinos. Intenta nuevamente.';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
