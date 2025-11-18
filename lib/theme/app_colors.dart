import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // --- Màu chính (Primary) ---
  static const Color primary = Color(0xFF00897B); // Teal 700
  static const Color primaryDark = Color(0xFF00695C); // Teal 800
  static const Color primaryLight = Color(0xFFB2DFDB); // Teal 100
  static const Color primaryText = Color(0xFF004D40); // Teal 900

  // --- Màu Nền (Background) ---
  static const Color background = Colors.white;
  static const Color backgroundInput = Color(0xFFF5F5F5); // Grey 100

  // --- Màu Chữ (Text) ---
  static const Color textPrimary = Color(0xFF212121); // Grey 900
  static const Color textSecondary = Color(0xFF757575); // Grey 600
  static const Color textOnPrimary = Colors.white;

  // --- Thành phần UI (Components) ---
  static const Color border = Color(0xFFE0E0E0); // Grey 300
  static const Color iconUnselected = Color(0xFF9E9E9E); // Grey 500

  // --- Màu Nhấn (Accent) ---
  static const Color accentWarm = Color(0xFFFFA000); // Amber 700
  static const Color accentCool = Color(0xFF1E88E5); // Blue 600

  // --- Màu khác ---
  static const Color danger = Color(0xFFD32F2F); // Red 700
  static const Color dangerBackground = Color(0xFFFFEBEE); // Red 50
}