import 'package:flutter/material.dart';

class AppTheme {
  // COLORS 
  static const Color primary = Color(0xFF040404);      
  static const Color secondary = Color(0xFFF8F8F8);   
  static const Color neutralDark = Color(0xFF1c1c1c); 
  static const  Color accentOrange = Color(0xFFAF6026); 
  static const Color brownMid = Color(0xFF644D2C);    
  static const Color yellow = Color(0xFFf8c064);        
  static const Color neutralLight = Color(0xFFBDB6AF); 
  static const Color teal = Color(0xFF698587);
 static const Color grey = Color(0xFF9E9E9E);       

  // Text Colors
  static const Color scaffoldBg = Color(0xFFF8F8F8);
  static const Color surface = Colors.white;
  static const Color error = Color(0xFFD32F2F);
  static const Color success = Color(0xFF388E3C);

  static final TextTheme textTheme = TextTheme(
    displayLarge: TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.w700,
      color: primary,
    ),
    displayMedium: TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.w600,
      color: secondary,
    ),
    headlineLarge: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.bold,
      color: primary,
    ),
    headlineMedium: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w600,
      color: secondary,
      
    ),
    titleLarge: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      color: accentOrange,
    ),
    bodyLarge: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      color: neutralDark,
    ),
    bodyMedium: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: neutralDark,
    ),
    labelLarge: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w700,
      color: accentOrange,
    ),
  );

  // BUTTON STYLES 🔘
  static final ButtonStyle elevatedButton = ElevatedButton.styleFrom(
    backgroundColor: accentOrange,
    foregroundColor: Colors.white,
    textStyle: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.bold,
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
    ),
  );

  static final ButtonStyle outlinedButton = OutlinedButton.styleFrom(
    foregroundColor: accentOrange,
    side: BorderSide(color: accentOrange),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
    ),
    textStyle: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w600,
    ),
  );

  // INPUT DECORATION
  static InputDecorationTheme inputDecoration = InputDecorationTheme(
    filled: true,
    fillColor: neutralLight,
    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide.none,
    ),
    hintStyle: TextStyle(color: neutralDark),
  );

  // THEME DATA 
  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: primary,
      scaffoldBackgroundColor: scaffoldBg,
      colorScheme: ColorScheme.light(
        primary: primary,
        onPrimary: Colors.white,
        secondary: accentOrange,
        onSecondary: Colors.white,
        surface: surface,
        onSurface: primary,
        error: error,
        onError: Colors.white,
        background: scaffoldBg,
        onBackground: primary,
        
      ),
      textTheme: textTheme,
      elevatedButtonTheme: ElevatedButtonThemeData(style: elevatedButton),
      outlinedButtonTheme: OutlinedButtonThemeData(style: outlinedButton),
      inputDecorationTheme: inputDecoration,
      iconTheme: IconThemeData(color: primary),
      appBarTheme: AppBarTheme(
        backgroundColor: accentOrange,
        elevation: 0,
        foregroundColor: primary,
        titleTextStyle: textTheme.headlineLarge,
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: primary,
      scaffoldBackgroundColor: primary,
      colorScheme: ColorScheme.dark(
        primary: primary,
        onPrimary: Colors.white,
        secondary: accentOrange,
        onSecondary: primary,
        surface: neutralDark,
        onSurface: neutralLight,
        background: primary,
        onBackground: neutralLight,
        error: error,
        onError: Colors.black,
      ),
      textTheme: textTheme.apply(
        bodyColor: neutralLight,
        displayColor: neutralLight,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(style: elevatedButton),
      outlinedButtonTheme: OutlinedButtonThemeData(style: outlinedButton),
      inputDecorationTheme: inputDecoration.copyWith(
        fillColor: neutralDark,
      ),
      iconTheme: IconThemeData(color: neutralLight),
      appBarTheme: AppBarTheme(
        backgroundColor: accentOrange,
        foregroundColor: neutralLight,
        elevation: 0,
      ),
    );
  }
}
