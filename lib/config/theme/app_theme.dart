import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:talaby_dashboard/core/utils/app_colors.dart';

class AppTheme {
  const AppTheme._();

  static ThemeData classatAppTheme = ThemeData(
    useMaterial3: true,
    colorSchemeSeed: AppColors.primary,
    scaffoldBackgroundColor: AppColors.white,
    brightness: Brightness.light,
    fontFamily: 'FrutigerArabic',
    textTheme: ThemeData.light().textTheme,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.white,
      centerTitle: true,
      titleTextStyle: TextStyle(
        fontFamily: 'FrutigerArabic',
        fontSize: 16.sp,
        fontWeight: FontWeight.w700,
        color: AppColors.primary,
      ),
      surfaceTintColor: AppColors.transparent,
      elevation: 0,
    ),
  );
}
