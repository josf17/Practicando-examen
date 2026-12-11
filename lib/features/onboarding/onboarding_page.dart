import 'package:flutter/material.dart';
import '../../core/service_locator.dart';
import '../destinations/presentation/destination_list_page.dart';
import '../destinations/presentation/destination_view_model.dart';
class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: Center(child: SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Image.asset('assets/images/background.png', height: 320, fit: BoxFit.contain,
          semanticLabel: 'Viajeros explorando una ciudad junto al mar'),
        const SizedBox(height: 32),
        Text('Bienvenido a TravelApp', textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 16),
        const Text('Explora destinos turísticos y consulta sus detalles incluso sin conexión después de descargarlos.',
          textAlign: TextAlign.center),
        const SizedBox(height: 32),
        FilledButton(onPressed: () => Navigator.pushReplacement(context,
          MaterialPageRoute<void>(builder: (_) => DestinationListPage(viewModel: getIt<DestinationViewModel>()))),
          child: const Text('Continuar')),
      ]),
    ))),
  );
}
