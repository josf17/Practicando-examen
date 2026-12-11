import 'package:flutter/material.dart';
import '../../core/service_locator.dart';
import '../main/main_page.dart';
import '../home/presentation/home_view_model.dart';
class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: Center(child: SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Image.asset('assets/images/welcome.png', width: 240, height: 240,
          semanticLabel: 'Claqueta de cine'),
        const SizedBox(height: 32),
        Text('Bienvenido a EasyMovie', textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 16),
        const Text('Explora películas, descubre sus detalles y guarda tus favoritas.',
          textAlign: TextAlign.center),
        const SizedBox(height: 32),
        FilledButton(onPressed: () => Navigator.pushReplacement(context,
          MaterialPageRoute<void>(builder: (_) => MainPage(viewModel: getIt<HomeViewModel>()))),
          child: const Text('Continuar')),
      ]),
    ))),
  );
}
