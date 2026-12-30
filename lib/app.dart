import 'package:material_ui/material_ui.dart';
import 'package:warrantybox/pages/splash_pages.dart';
import 'package:warrantybox/theme/theme_data.dart';

class WarrantyBoxApp extends StatelessWidget {
  const WarrantyBoxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Warranty Box',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const SplashPages(),
    );
  }
}
