import 'package:book_shelf/core/styles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

final ThemeData appTheme = ThemeData(
  // primaryColor: AppColors.primaryColor,
  scaffoldBackgroundColor: AppColors.primaryColor,
  appBarTheme: const AppBarTheme(
    systemOverlayStyle: SystemUiOverlayStyle(
      statusBarColor: Colors.white,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
    ),
  ),
  colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryColor),
  textTheme: const TextTheme(
    displayLarge: TextStyle(color: Colors.white),
    titleMedium: TextStyle(color: AppColors.mutedColor),
  ),
);
