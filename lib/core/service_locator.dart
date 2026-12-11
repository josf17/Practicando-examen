import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'app_database.dart';
import '../features/destinations/domain/destination_repository.dart';
import '../features/destinations/infrastructure/destination_repository_impl.dart';
import '../features/destinations/infrastructure/remote/destination_api.dart';
import '../features/destinations/infrastructure/local/destination_dao.dart';
import '../features/destinations/application/get_destinations_use_case.dart';
import '../features/destinations/presentation/destination_view_model.dart';
final getIt = GetIt.instance;
void setupDependencies() {
  getIt.registerLazySingleton<http.Client>(() => http.Client());
  getIt.registerLazySingleton<AppDatabase>(() => AppDatabase());
  getIt.registerLazySingleton<DestinationDao>(() => DestinationDao(appDatabase: getIt()));
  // Supply the instructor's listing URL with --dart-define=DESTINATIONS_URL=...
  getIt.registerLazySingleton<DestinationApi>(() => DestinationApi(client: getIt(),
    endpoint: const String.fromEnvironment('DESTINATIONS_URL')));
  getIt.registerLazySingleton<DestinationRepository>(() => DestinationRepositoryImpl(api: getIt(), dao: getIt()));
  getIt.registerLazySingleton<GetDestinationsUseCase>(() => GetDestinationsUseCase(repository: getIt()));
  getIt.registerLazySingleton<DestinationViewModel>(() => DestinationViewModel(getDestinations: getIt()));
}
