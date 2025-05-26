import 'package:flutter/material.dart';

@immutable
class ColorConstants {
  static const fontFamily = 'Poppins';
  static const primary = Color(0xFF373cd7);
  static const textColor = Color(0xFF35485d);
  static const scafoldBG = Color(0xFFF5F5F5);
  const ColorConstants._();
}

@immutable
class Themes {
  static ThemeData light = ThemeData(
    useMaterial3: true,
    fontFamily: ColorConstants.fontFamily,
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: AppBarTheme(
      elevation: 0,
      titleSpacing: 10,
      backgroundColor: Colors.white,
      foregroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      iconTheme: IconThemeData(size: 20, color: ColorConstants.textColor),
    ),
    inputDecorationTheme: InputDecorationTheme(
      isDense: true,
      contentPadding: EdgeInsets.all(12),
      border: _border(ColorConstants.primary),
      focusedBorder: _border(ColorConstants.textColor),
      labelStyle: TextStyle(
        color: ColorConstants.textColor,
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
      hintStyle: TextStyle(
        color: ColorConstants.textColor.withAlpha(127),
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
    ),
  );
  const Themes._();
}

InputBorder _border(Color color) =>
    OutlineInputBorder(borderSide: BorderSide(color: color, width: .5));
