import 'package:material_ui/material_ui.dart';
import 'package:warrantybox/pages/splash_pages.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashPages(),
    );
  }
}