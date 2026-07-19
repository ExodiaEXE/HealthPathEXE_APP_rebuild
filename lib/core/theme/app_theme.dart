import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.backgroundLight,

      // Định nghĩa kiểu chữ tập trung
      textTheme: const TextTheme(
        // Tiêu đề lớn (Ví dụ: "Hôm nay bạn muốn nghe gì?")
        headlineLarge: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: AppColors.textDark,
        ),
        // Tiêu đề phụ/Mục lục viết hoa (Ví dụ: "GỢI Ý THEO TRẠNG THÁI")
        titleSmall: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: AppColors.textLightGrey,
          letterSpacing: 0.5,
        ),
        displaySmall: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: AppColors.textDark,
          letterSpacing: 0.5,
        ),
        // Chữ danh sách chính
        bodyLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: AppColors.textMain,
        ),
        // Chữ danh sách phụ nhỏ
        bodySmall: TextStyle(
          fontSize: 12,
          color: AppColors.textMuted,
        ),
        // Chữ chú thích nhạt trên đầu
        labelMedium: TextStyle(
          fontSize: 15,
          color: AppColors.textLightGrey,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}