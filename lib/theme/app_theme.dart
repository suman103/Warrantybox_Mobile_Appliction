import 'package:material_ui/material_ui.dart';

// All app colours in one place
class AppColors {
  static const primary = Color(0xFF2B2B2B); // dark grey
  static const accent = Color(0xFFE0C1C1); // pink button
  static const field = Color(0xFFD9D9D9); // grey input box
  static const background = Color.fromARGB(255, 140, 87, 87);
  static const muted = Color(0xFF757575); // light text
}

class AppTheme {
  static ThemeData get light {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.accent,
        primary: AppColors.primary,
      ),
      scaffoldBackgroundColor: AppColors.background,
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.accent,
          foregroundColor: Colors.black,
          textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.accent,
          foregroundColor: Colors.black,
          minimumSize: const Size.fromHeight(50),
        ),
      ),
      inputDecorationTheme: const InputDecorationThemeData(
        filled: true,
        fillColor: AppColors.field,
        border: OutlineInputBorder(),
      ),
    );
  }
}