import 'package:material_ui/material_ui.dart';

/// Every colour in the app lives here.
class AppColors {
  AppColors._();

  static const ink = Color(0xFF1B1C1F); // text, dark cards, active tab
  static const blush = Color(0xFFE4C6C6); // brand colour used for buttons
  static const mist = Color(0xFFF2F0F0); // app background
  static const line = Color(0xFFE2DEDE); // borders and dividers
  static const muted = Color(0xFF6E6A6A); // secondary text

  // Warranty status colours
  static const active = Color(0xFF2F7D5B);
  static const expiring = Color(0xFFC9861A);
  static const expired = Color(0xFFB5423C);
}

/// Font family names. They must match the names in pubspec.yaml.
class AppFonts {
  AppFonts._();

  static const display = 'Bricolage'; // headings and big numbers
  static const body = 'DMSans'; // everything else
}

/// Ready-made text styles so every screen uses the same type scale.
class AppText {
  AppText._();

  static TextStyle display(
    double size, {
    Color color = AppColors.ink,
    FontWeight weight = FontWeight.w800,
    double height = 1.1,
  }) {
    return TextStyle(
      fontFamily: AppFonts.display,
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: -size * 0.02,
    );
  }

  static TextStyle body(
    double size, {
    Color color = AppColors.ink,
    FontWeight weight = FontWeight.w400,
    double height = 1.4,
  }) {
    return TextStyle(
      fontFamily: AppFonts.body,
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
    );
  }
}

/// The one theme used by the whole app. Set it in app.dart.
class AppTheme {
  AppTheme._();

  static TextTheme get _textTheme => TextTheme(
    displayLarge: AppText.display(40),
    headlineLarge: AppText.display(32),
    headlineMedium: AppText.display(26),
    headlineSmall: AppText.display(22),
    titleLarge: AppText.display(20, weight: FontWeight.w700),
    titleMedium: AppText.body(16, weight: FontWeight.w700),
    titleSmall: AppText.body(14, weight: FontWeight.w700),
    bodyLarge: AppText.body(16, height: 1.5),
    bodyMedium: AppText.body(14, height: 1.45),
    bodySmall: AppText.body(12, color: AppColors.muted),
    labelLarge: AppText.body(15, weight: FontWeight.w700),
    labelMedium: AppText.body(12, weight: FontWeight.w500),
    labelSmall: AppText.body(11, weight: FontWeight.w500),
  );

  static ThemeData get light {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.blush,
          brightness: Brightness.light,
        ).copyWith(
          primary: AppColors.ink,
          onPrimary: Colors.white,
          secondary: AppColors.blush,
          onSecondary: AppColors.ink,
          surface: Colors.white,
          onSurface: AppColors.ink,
          error: AppColors.expired,
        );

    const buttonText = TextStyle(
      fontFamily: AppFonts.body,
      fontSize: 16,
      fontWeight: FontWeight.w700,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      fontFamily: AppFonts.body,
      textTheme: _textTheme,
      scaffoldBackgroundColor: AppColors.mist,

      // Buttons
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.blush,
          foregroundColor: AppColors.ink,
          minimumSize: const Size.fromHeight(54),
          shape: const StadiumBorder(),
          elevation: 0,
          textStyle: buttonText,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.ink,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(54),
          shape: const StadiumBorder(),
          textStyle: buttonText,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.ink,
          minimumSize: const Size.fromHeight(54),
          shape: const StadiumBorder(),
          side: const BorderSide(color: AppColors.line),
          textStyle: buttonText,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.ink,
          textStyle: buttonText.copyWith(fontSize: 14),
        ),
      ),

      // Text fields on light screens
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        hintStyle: AppText.body(15, color: AppColors.muted),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.line),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.ink, width: 1.5),
        ),
      ),

      // Bottom navigation bar
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        height: 68,
        indicatorColor: AppColors.blush,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return AppText.body(
            12,
            weight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? AppColors.ink : AppColors.muted,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 24,
            color: selected ? AppColors.ink : AppColors.muted,
          );
        }),
      ),

      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: AppColors.line),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.line,
        thickness: 1,
        space: 1,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppColors.blush
              : Colors.white,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppColors.ink
              : AppColors.line,
        ),
        trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.ink,
        contentTextStyle: AppText.body(14, color: Colors.white),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }
}
