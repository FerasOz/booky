import 'package:book_shelf/core/styles/app_colors.dart';
import 'package:flutter/material.dart';

final ThemeData appTheme = ThemeData(
  // primaryColor: AppColors.primaryColor,
  scaffoldBackgroundColor: AppColors.primaryColor,
  colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryColor),
  textTheme: const TextTheme(
    displayLarge: TextStyle(color: Colors.white),
    titleMedium: TextStyle(color: AppColors.mutedColor),
  ),
);
