import 'package:flutter/material.dart';
import 'core/service_locator.dart';
import 'core/theme.dart';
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
    title: 'TravelApp', debugShowCheckedModeBanner: false,
    theme: AppTheme.light(), darkTheme: AppTheme.dark(), themeMode: ThemeMode.system,
    home: const OnboardingPage(),
  );
}
