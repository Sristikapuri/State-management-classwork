import 'package:flutter/material.dart';
import 'package:state_management_classwork/theme/app_colors.dart';

abstract final class AppTheme {
  static ThemeData get light => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.creamBackground,
        fontFamily: 'Roboto',
        colorScheme: const ColorScheme.light(
          primary: AppColors.headerBrown,
          onPrimary: Colors.white,
          surface: AppColors.cardWhite,
          onSurface: AppColors.textPrimary,
        ),
      );

  static const appTitle = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: Colors.white,
    height: 1.15,
    letterSpacing: -0.3,
  );

  static const appSubtitle = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: AppColors.subtitleTerracotta,
    height: 1.2,
  );

  static const itemName = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.25,
  );

  static const itemPrice = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.2,
  );

  static const quantity = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static const totalLabel = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    letterSpacing: 1.2,
    color: AppColors.textSecondary,
  );

  static const totalAmount = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    height: 1.1,
    letterSpacing: -0.5,
  );

  static const placeOrder = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  static const badgeCount = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w700,
    color: AppColors.badgeText,
  );
}
