import 'package:flutter/material.dart';

class AppTheme {

  // definisi warna tema dark dan light
  
  // Tema dark atau DarkTheme
  static const Color darkAccentColor = Color.fromARGB(255, 0, 188, 212);
  static const Color darkPrimaryBackgroundColor = Color.fromARGB(255, 36, 36, 36);
  static const Color darkSurfaceColor = Color.fromARGB(255, 40, 40, 40);
  static const Color darkAppBarColor = Color.fromARGB(255, 32, 68, 72);
  static const Color darkPrimaryTextColor = Colors.white;

  // Tema light atay LightTheme
  static const Color lightAccentColor = Colors.blueAccent;
  static const Color lightPrimaryBackgroundColor = Color(0xFFF2F2F7);
  static const Color lightSurfaceColor = Colors.white;
  static const Color lightAppBarColor = Colors.white;
  static const Color lightPrimaryTextColor = Colors.black87;

  // warna universal
  static const Color secondaryTextColor = Colors.grey;
  static const Color successColor = Colors.greenAccent;
  static const Color streakColor = Colors.orange;
  static const Color destrctiveColor = Colors.redAccent;


  // Bagian 2: buku panduan design warna
  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: darkPrimaryBackgroundColor,
    
    // skema warna nya
    colorScheme: const ColorScheme.dark(
      primary: darkAccentColor,
      secondary: darkAccentColor,
      surface: darkSurfaceColor,
      onPrimary: Colors.white,
      onSurface: Colors.white,
  
    ),

    // aturan khusus buat appbar
    appBarTheme: const AppBarTheme(
      backgroundColor: darkAppBarColor,
      elevation: 0,
      titleTextStyle: TextStyle(
        color: darkPrimaryTextColor,
        fontSize: 20,
        fontWeight: FontWeight.bold
      ),
      iconTheme: IconThemeData(color: darkPrimaryTextColor)
    ),

    // aturan buat card
    cardTheme: CardThemeData(
      color: darkSurfaceColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
    ),

    // aturan botnavbar
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: darkSurfaceColor,
      selectedItemColor: darkAccentColor,
      unselectedItemColor: secondaryTextColor,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: darkAccentColor,
        foregroundColor: Colors.white
      )
    )
  );



  // definisi tema terangnya
    static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: lightPrimaryBackgroundColor,
    
    // skema warna nya
    colorScheme: const ColorScheme.light(
      primary: lightAccentColor,
      secondary: lightAccentColor,
      surface: lightSurfaceColor,
      onPrimary: Colors.white,
      onSurface: Colors.black87
    ),

    // aturan khusus buat appbar
    appBarTheme: const AppBarTheme(
      backgroundColor: lightAppBarColor,
      elevation: 1,
      titleTextStyle: TextStyle(
        color: lightPrimaryTextColor,
        fontSize: 20,
        fontWeight: FontWeight.bold
      ),
      iconTheme: IconThemeData(color: lightPrimaryTextColor)

    ),

    // aturan buat card
    cardTheme: CardThemeData(
      color: lightSurfaceColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
    ),

    // aturan botnavbar
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: lightSurfaceColor,
      selectedItemColor: lightAccentColor,
      unselectedItemColor: secondaryTextColor,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: lightAccentColor,
        foregroundColor: Colors.white
      )
    )
  );
}