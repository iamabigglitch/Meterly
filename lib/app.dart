import 'package:material_ui/material_ui.dart';
import 'package:meterly/pages/splash_screen.dart';
import 'package:meterly/themes/theme_data.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: getApplicationTheme(),
        home: SplashScreen());
  }
}
