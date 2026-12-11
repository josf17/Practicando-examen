import 'package:flutter/material.dart';
import 'core/service_locator.dart';
import 'features/onboarding/onboarding_page.dart';
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupDependencies();
  runApp(const MainApp());
}
class MainApp extends StatelessWidget {
  const MainApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'EasyMovie', debugShowCheckedModeBanner: false,
    theme: ThemeData(useMaterial3: true, colorSchemeSeed: const Color(0xFF4146A6)),
    home: const OnboardingPage(),
  );
}
