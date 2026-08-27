import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

ThemeData buildAppTheme() {
  const ColorScheme colorScheme = ColorScheme.light(
    primary: Color(0xFFC62828),
    primaryContainer: Color(0xFF8E0000),
    secondary: Color(0xFF2E7D32),
    secondaryContainer: Color(0xFF1B5E20),
    surface: Color(0xFFFFF8E1),
    error: Color(0xFFD32F2F),
    onPrimary: Colors.white,
    onSecondary: Colors.grey,
    onSurface: Colors.black,
    onError: Colors.white,
    brightness: Brightness.light,
  );

  return ThemeData(
    colorScheme: colorScheme,
    useMaterial3: true,
    scaffoldBackgroundColor: colorScheme.surface,
    textTheme: GoogleFonts.mountainsOfChristmasTextTheme(
      TextTheme(
        displayLarge: TextStyle(fontSize: 72, fontWeight: FontWeight.w400, color: Colors.black),
        displayMedium: TextStyle(fontSize: 56, fontWeight: FontWeight.w500, color: Colors.black),
        displaySmall: TextStyle(fontSize: 42, fontWeight: FontWeight.w400, color: Colors.black),
        headlineMedium: TextStyle(fontSize: 32, fontWeight: FontWeight.w400, color: Colors.black),
        headlineSmall: TextStyle(fontSize: 24, fontWeight: FontWeight.w400, color: Colors.black),
        titleLarge: TextStyle(fontSize: 48, fontWeight: FontWeight.w500, color: Colors.black),
        bodyLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.w400, color: Colors.black),
        bodyMedium: TextStyle(fontSize: 32, fontWeight: FontWeight.w500, color: Colors.black),
        labelLarge: TextStyle(fontSize: 24, fontWeight: FontWeight.w500, color: Colors.black),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: colorScheme.onSecondary,
        textStyle: GoogleFonts.mountainsOfChristmas(fontSize: 32, fontWeight: FontWeight.w600),
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        fixedSize: const Size.fromHeight(100),
      ),
    ),



    appBarTheme: AppBarTheme(
      backgroundColor: colorScheme.surface,
      titleTextStyle: GoogleFonts.mountainsOfChristmas(
        fontSize: 28,
        fontWeight: FontWeight.w500,
        color: Colors.black,
      ),
      centerTitle: true,
      elevation: 8,
    ),

    // pageTransitionsTheme: PageTransitionsTheme(
    //   builders: {
    //     TargetPlatform.android: ZoomPageTransitionsBuilder(),
    //     TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
    //   },
    // ),
  );
}
