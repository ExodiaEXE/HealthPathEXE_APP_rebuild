// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'app_colors.dart';
//
// class AppTheme {
//   static ThemeData get lightTheme {
//     return ThemeData(
//       useMaterial3: true,
//       scaffoldBackgroundColor: AppColors.background,
//       colorScheme: const ColorScheme.light(
//         primary: AppColors.softGreen,
//         secondary: AppColors.lightBlue,
//         surface: AppColors.surface,
//       ),
//       // Cấu hình Font chữ mặc định nhẹ nhàng (Bản tròn, dễ đọc)
//       //fontFamily: 'Outfits',
//
//       textTheme: GoogleFonts.outfitTextTheme(
//         const TextTheme(
//           headlineMedium: TextStyle(
//             fontSize: 24,
//             fontWeight: FontWeight.bold,
//             color: AppColors.textPrimary,
//           ),
//           bodyLarge: TextStyle(
//             fontSize: 16,
//             color: AppColors.textPrimary,
//           ),
//           bodyMedium: TextStyle(
//             fontSize: 14,
//             color: AppColors.textSecondary,
//           ),
//         ),
//       ),
//       // Custom cấu hình cho BottomNavigationBar
//       bottomNavigationBarTheme: const BottomNavigationBarThemeData(
//         backgroundColor: AppColors.surface,
//         selectedItemColor: AppColors.softGreen,
//         unselectedItemColor: AppColors.textSecondary,
//         elevation: 8,
//         type: BottomNavigationBarType.fixed,
//       ),
//     );
//   }
// }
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