import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF8B4513); // Un marrón oscuro para elementos principales
  static const Color secondary = Color(0xFFD2B48C); // Un tono beige claro para acentos
  static const Color background = Color(0xFFF5F5DC); // Fondo un poco más crema
  static const Color surface = Color(0xFFFFFFFF);
  static const Color text = Color(0xFF2F2F2F); // Texto oscuro
  static const Color textLight = Color(0xFF757575);
  static const Color cardBackground = Color(0xFF8B4513); // Color café completo para los productos
  static const Color iconColor = Color(0xFF8B4513); // Iconos en el color primario
  static const Color coffeeLight = Color(0xFFD2B48C); // El color café claro que sustituye al morado
}

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    primaryColor: AppColors.primary,
    colorScheme: const ColorScheme.light(
      primary: AppColors.primary,
      secondary: AppColors.coffeeLight,
      background: AppColors.background,
      surface: AppColors.surface,
      onPrimary: Colors.white,
      onSecondary: Colors.black,
    ),
    scaffoldBackgroundColor: AppColors.background,
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
          fontSize: 28.0, fontWeight: FontWeight.bold, color: AppColors.text, fontFamily: 'Roboto'),
      headlineMedium: TextStyle(
          fontSize: 24.0, fontWeight: FontWeight.bold, color: AppColors.text, fontFamily: 'Roboto'),
      titleLarge: TextStyle(
          fontSize: 20.0, fontWeight: FontWeight.w600, color: AppColors.text, fontFamily: 'Roboto'),
      bodyLarge: TextStyle(fontSize: 16.0, color: AppColors.text, fontFamily: 'Roboto'),
      bodyMedium: TextStyle(fontSize: 14.0, color: AppColors.textLight, fontFamily: 'Roboto'),
      labelLarge: TextStyle(fontSize: 14.0, fontWeight: FontWeight.bold, color: AppColors.primary, fontFamily: 'Roboto'),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.background,
      elevation: 0,
      foregroundColor: AppColors.text,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: AppColors.text,
        fontSize: 22,
        fontWeight: FontWeight.bold,
        fontFamily: 'Roboto'
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: AppColors.primary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'Roboto'),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.grey.shade100,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.primary, width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      hintStyle: TextStyle(color: AppColors.textLight.withOpacity(0.7)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    ),
    cardTheme: CardThemeData(
      elevation: 4,
      color: AppColors.cardBackground,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      margin: EdgeInsets.zero,
    ),
    iconTheme: const IconThemeData(
      color: AppColors.iconColor,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
    )
  );
}