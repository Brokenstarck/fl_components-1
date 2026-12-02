import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Colors.green;

  static final ThemeData lightTheme = ThemeData.light().copyWith(
        appBarTheme: AppBarTheme(
          // Color primario
          backgroundColor: primary,
        ),

        listTileTheme: ListTileThemeData(
          iconColor: primary,
        ),

        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom( 
            backgroundColor: Colors.green.withValues(alpha: 0.15),
            foregroundColor: primary,
          )
        ),

        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: primary,
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.zero
            )

          )
        ),

        inputDecorationTheme: InputDecorationTheme(
          floatingLabelStyle: TextStyle(color: primary),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide( color: primary),
            borderRadius: BorderRadius.only( bottomLeft: Radius.circular(20), topRight: Radius.circular(20))
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide( color: primary),
            borderRadius: BorderRadius.only( bottomLeft: Radius.circular(20), topRight: Radius.circular(20))
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.only( bottomLeft: Radius.circular(20), topRight: Radius.circular(20))
          ),
        )

      );

}