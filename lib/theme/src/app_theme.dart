import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '/theme/theme.dart';

class AppTheme {
  static ThemeData appTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
    // indicatorColor: AppColors.primary,
    primaryColor: AppColors.materialColor(AppColors.primary),
    useMaterial3: true,
    fontFamily: 'Inter',
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      backgroundColor: AppColors.primary,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: AppColors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      titleTextStyle: TextStyle(
        color: AppColors.white,
        fontSize: 20,
        fontFamily: 'Inter',
      ),
      iconTheme: IconThemeData(color: AppColors.white),
    ),
    inputDecorationTheme: const InputDecorationTheme(
      filled: true,
      fillColor: AppColors.inputFill,
      border: OutlineInputBorder(borderSide: BorderSide.none),
    ),
    scaffoldBackgroundColor: AppColors.scaffoldBackgroundColor,
    dividerColor: AppColors.grey300,
  );
}
