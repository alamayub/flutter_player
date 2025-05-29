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
      titleTextStyle: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w500,
        color: ColorConstants.primary,
      ),
      iconTheme: IconThemeData(size: 20, color: ColorConstants.textColor),
    ),
    inputDecorationTheme: InputDecorationTheme(
      isDense: true,
      contentPadding: EdgeInsets.all(12),
      border: _border(ColorConstants.textColor),
      enabledBorder: _border(ColorConstants.textColor),
      focusedBorder: _border(ColorConstants.primary),
      prefixIconConstraints: const BoxConstraints(maxHeight: 40),
      suffixIconConstraints: const BoxConstraints(maxHeight: 40),
      focusedErrorBorder: _border(Colors.red),
      errorBorder: _border(Colors.red),
      errorStyle: TextStyle(
        fontSize: 0,
        height: 1,
        fontWeight: FontWeight.w500,
        color: Colors.red,
      ),
      labelStyle: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: ColorConstants.textColor,
      ),
      hintStyle: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: ColorConstants.textColor.withAlpha(127),
      ),
    ),
    popupMenuTheme: PopupMenuThemeData(),
  );
  const Themes._();
}

InputBorder _border(Color color) =>
    OutlineInputBorder(borderSide: BorderSide(color: color, width: .5));
