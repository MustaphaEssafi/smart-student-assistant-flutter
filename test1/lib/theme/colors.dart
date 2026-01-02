

import 'package:flutter/material.dart';
import 'app_theme.dart';

ThemeData appTheme=ThemeData(
  useMaterial3: true,
  primaryColor: AppColor.primary,
  scaffoldBackgroundColor: AppColor.background,
  fontFamily: 'Roboto',

  appBarTheme: const AppBarTheme(
    backgroundColor: AppColor.primary,
    foregroundColor: Colors.white,
    centerTitle: true,
  ),
  textTheme: const TextTheme(
    headlineMedium: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.bold
    ),
    bodyMedium: TextStyle(fontSize: 16),
  ),

  drawerTheme: const DrawerThemeData(
    backgroundColor: Colors.white
  ),
);