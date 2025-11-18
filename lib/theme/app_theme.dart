import 'package:flutter/material.dart';
import 'app_colors.dart';

// Đây là phần mở rộng theme, được sử dụng trong các Tab
// để gọi màu tùy chỉnh (ví dụ: colors.accentWarm)
@immutable
class AppColorExtension extends ThemeExtension<AppColorExtension> {
  const AppColorExtension({
    required this.accentWarm,
    required this.accentCool,
    required this.danger,
    required this.dangerBackground,
  });

  final Color? accentWarm;
  final Color? accentCool;
  final Color? danger;
  final Color? dangerBackground;

  @override
  AppColorExtension copyWith({
    Color? accentWarm,
    Color? accentCool,
    Color? danger,
    Color? dangerBackground,
  }) {
    return AppColorExtension(
      accentWarm: accentWarm ?? this.accentWarm,
      accentCool: accentCool ?? this.accentCool,
      danger: danger ?? this.danger,
      dangerBackground: dangerBackground ?? this.dangerBackground,
    );
  }

  @override
  AppColorExtension lerp(AppColorExtension? other, double t) {
    if (other is! AppColorExtension) {
      return this;
    }
    return AppColorExtension(
      accentWarm: Color.lerp(accentWarm, other.accentWarm, t),
      accentCool: Color.lerp(accentCool, other.accentCool, t),
      danger: Color.lerp(danger, other.danger, t),
      dangerBackground: Color.lerp(dangerBackground, other.dangerBackground, t),
    );
  }
}

// Đây là class Theme chính
class AppTheme {
  AppTheme._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: AppColors.primary,
    primaryColorDark: AppColors.primaryDark,
    primaryColorLight: AppColors.primaryLight,
    scaffoldBackgroundColor: AppColors.background,

    // Thêm AppColorExtension vào
    extensions: const <ThemeExtension<dynamic>>[
      AppColorExtension(
        accentWarm: AppColors.accentWarm,
        accentCool: AppColors.accentCool,
        danger: AppColors.danger,
        dangerBackground: AppColors.dangerBackground,
      ),
    ],

    // Cấu hình AppBar
    appBarTheme: const AppBarTheme(
      elevation: 0,
      backgroundColor: AppColors.background,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: TextStyle(
        color: AppColors.textPrimary,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
      iconTheme: IconThemeData(color: AppColors.textPrimary),
    ),

    // Cấu hình Text
    textTheme:
        const TextTheme(
          titleLarge: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
          titleMedium: TextStyle(color: AppColors.textPrimary),
          bodyLarge: TextStyle(color: AppColors.textSecondary),
          bodyMedium: TextStyle(color: AppColors.textSecondary),
        ).apply(
          fontFamily: 'Roboto', // Bạn có thể đổi font ở đây
          bodyColor: AppColors.textPrimary,
          displayColor: AppColors.textPrimary,
        ),

    // Cấu hình Nút bấm
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textOnPrimary,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),

    // Cấu hình Ô nhập liệu
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.backgroundInput,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.primary, width: 2),
      ),
      labelStyle: const TextStyle(color: AppColors.textSecondary),
      prefixIconColor: AppColors.textSecondary,
    ),

    // Cấu hình Chip (dùng trong screen1)
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.backgroundInput,
      selectedColor: AppColors.primary,
      labelStyle: const TextStyle(
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w500,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
      side: BorderSide.none,
    ),

    // Cấu hình Bottom Navigation
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      backgroundColor: AppColors.background,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.iconUnselected,
      selectedLabelStyle: TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
      unselectedLabelStyle: TextStyle(
        fontWeight: FontWeight.w500,
        fontSize: 12,
      ),
      showSelectedLabels: true,
      showUnselectedLabels: true,
    ),
  );
}
