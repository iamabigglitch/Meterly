import 'package:material_ui/material_ui.dart';

ThemeData getApplicationTheme() {
  return ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
    fontFamily: 'IBM Plex Sans',
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF00696B),
        foregroundColor: Colors.white,
        textStyle: const TextStyle(
          fontFamily: 'IBM Plex Sans',
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5),
        ),
      ),
    ),
    appBarTheme: AppBarTheme(
      centerTitle: true,
      backgroundColor: Colors.teal[50],
      elevation: 4,
      shadowColor: Colors.black,
      titleTextStyle: const TextStyle(
        fontFamily: 'IBM Plex Sans',
        fontSize: 16,
        color: Colors.black,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}