import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:travel_app/core/service_locator.dart';
import 'package:travel_app/main.dart';
import 'package:travel_app/features/destinations/domain/destination.dart';
import 'package:travel_app/features/destinations/domain/destination_catalog.dart';
import 'package:travel_app/features/destinations/domain/destination_repository.dart';
import 'package:travel_app/features/destinations/application/get_destinations_use_case.dart';
import 'package:travel_app/features/destinations/presentation/destination_view_model.dart';

class Catalog implements DestinationRepository {
  @override
  Future<DestinationCatalog> getDestinations() async => DestinationCatalog(
    fromCache: true, destinations: [Destination(id: '1', image: 'https://example.com/image.jpg',
      title: 'Test destination', country: 'Country', city: 'City', type: 'Nature',
      bestSeason: 'Spring', duration: '3 days', price: '100 USD', rating: 4.5,
      synopsis: 'Test synopsis', highlights: ['Lake', 'Mountain'])]);
}
void main() {
  testWidgets('onboarding replaces its route and detail returns to the catalog', (tester) async {
    final model = DestinationViewModel(getDestinations: GetDestinationsUseCase(repository: Catalog()));
    getIt.registerSingleton<DestinationViewModel>(model);
    addTearDown(() async { await getIt.reset(); model.dispose(); });
    await tester.pumpWidget(const MainApp());
    expect(find.text('Bienvenido a TravelApp'), findsOneWidget);
    await tester.tap(find.text('Continuar'));
    await tester.pumpAndSettle();
    expect(find.text('Test destination'), findsOneWidget);
    expect(find.text('País: Country'), findsOneWidget);
    expect(find.text('Ciudad: City'), findsOneWidget);
    expect(find.text('Tipo: Nature'), findsOneWidget);
    expect(find.text('Mostrando destinos guardados.'), findsOneWidget);
    expect(tester.state<NavigatorState>(find.byType(Navigator)).canPop(), isFalse);
    await tester.tap(find.text('Test destination'));
    await tester.pumpAndSettle();
    expect(find.text('Mejor temporada: Spring'), findsOneWidget);
    expect(find.text('Duración: 3 days'), findsOneWidget);
    expect(find.text('Precio: 100 USD'), findsOneWidget);
    expect(find.text('Calificación: 4.5'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('• Mountain'), 200,
      scrollable: find.byType(Scrollable).last);
    expect(find.text('Test synopsis'), findsOneWidget);
    expect(find.text('• Lake'), findsOneWidget);
    expect(find.text('• Mountain'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Destinos'), findsOneWidget);
    expect(find.text('Bienvenido a TravelApp'), findsNothing);
  });
  testWidgets('uses the shared dark theme when the device is dark', (tester) async {
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
    await tester.pumpWidget(const MainApp());
    final context = tester.element(find.text('Continuar'));
    expect(Theme.of(context).brightness, Brightness.dark);
    expect(Theme.of(context).useMaterial3, isTrue);
  });
}
