import 'package:bloc_state_management/pages/splash_page.dart';
import 'package:bloc_state_management/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bloc State Management',
      theme: getApplicationThemeData(),
      home: const SplashPage(),
    );
  }
}
