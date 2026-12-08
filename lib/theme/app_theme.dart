
import 'package:flutter/material.dart';

class AppTheme {

  
  // 1. COLORES PRINCIPALES
  static const Color primary = Colors.green;
  static const Color secondary = Colors.lightGreen;

  static const Color background = Color(0xFFF5F5F5);
  static const Color cardColor = Colors.white;

  static const Color primaryText = Color(0xFF212121);
  static const Color secondaryText = Colors.grey;

  static const Color error = Colors.red;

  
  // 2. MEDIDAS GENERALES
 

  static const double padding = 16;
  static const double borderRadius = 12;
  static const double elevation = 3;


  // 3. TEMA CLARO
 

  static final ThemeData lightTheme = ThemeData.light().copyWith(

    useMaterial3: true,

    scaffoldBackgroundColor: background,

    colorScheme: ColorScheme.fromSeed(
      seedColor: primary,
      brightness: Brightness.light,
    ),


    // 4. APP BAR
  

    appBarTheme: const AppBarTheme(
      backgroundColor: primary,
      foregroundColor: Colors.white,
      elevation: 2,
      centerTitle: true,
      iconTheme: IconThemeData(
        color: Colors.white,
      ),
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),

   
    // 5. TEXT THEME
   

    textTheme: const TextTheme(

      headlineLarge: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: primaryText,
      ),

      headlineMedium: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: primaryText,
      ),

      titleLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: primaryText,
      ),

      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: primaryText,
      ),

      bodyLarge: TextStyle(
        fontSize: 16,
        color: primaryText,
      ),

      bodyMedium: TextStyle(
        fontSize: 14,
        color: primaryText,
      ),

      bodySmall: TextStyle(
        fontSize: 12,
        color: secondaryText,
      ),

    ),

  
    // 6. LIST TILE
  

    listTileTheme: const ListTileThemeData(
      iconColor: primary,
      textColor: primaryText,
      contentPadding: EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 4,
      ),
    ),


    // 7. TEXT BUTTON


    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        backgroundColor: primary.withValues(alpha: 0.15),
        foregroundColor: primary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    ),

   
    // 8. ELEVATED BUTTON


    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 3,
        padding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 14,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    ),


    // 9. OUTLINED BUTTON


    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: primary,
        side: const BorderSide(
          color: primary,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    ),

    // 10. FLOATING ACTION BUTTON
  

    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: primary,
      foregroundColor: Colors.white,
    ),

  
    // 11. INPUT DECORATION


    inputDecorationTheme: InputDecorationTheme(

      filled: true,
      fillColor: Colors.white,

      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),

      floatingLabelStyle: const TextStyle(
        color: primary,
      ),

      prefixIconColor: primary,
      suffixIconColor: secondaryText,

      // BORDE NORMAL
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius),
      ),

      // BORDE SIN FOCO
      enabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(
          color: primary,
        ),
        borderRadius: BorderRadius.circular(borderRadius),
      ),

      // BORDE CON FOCO
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(
          color: primary,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(borderRadius),
      ),

      // BORDE DE ERROR
      errorBorder: OutlineInputBorder(
        borderSide: const BorderSide(
          color: error,
        ),
        borderRadius: BorderRadius.circular(borderRadius),
      ),

      focusedErrorBorder: OutlineInputBorder(
        borderSide: const BorderSide(
          color: error,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
    ),


    // 12. CARD
  

    cardTheme: CardThemeData(
      color: cardColor,
      elevation: elevation,
      margin: const EdgeInsets.all(8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      clipBehavior: Clip.antiAlias,
    ),

  
    // 13. CHECKBOX


    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primary;
        }
        return null;
      }),
    ),

    // 14. SWITCH


    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primary;
        }
        return null;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return secondary.withValues(alpha: 0.4);
        }
        return null;
      }),
    ),

    // 15. DIALOG


    dialogTheme: DialogThemeData(
      backgroundColor: Colors.white,
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      titleTextStyle: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: primaryText,
      ),
      contentTextStyle: const TextStyle(
        fontSize: 14,
        color: primaryText,
      ),
    ),


    // 16. DIVIDER


    dividerTheme: const DividerThemeData(
      color: Colors.black12,
      thickness: 1,
      space: 16,
    ),
  
    // 17. ICONOS
    iconTheme: const IconThemeData(
      color: primary,
      size: 24,
    ),
  );

}
