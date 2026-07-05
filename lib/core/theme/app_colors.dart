// import 'package:flutter/material.dart';
//
// class AppColors {
//   // Màu chủ đạo (Nature & Pastel)
//   static const Color sageGreen = Color(0xFF5CA37B);
//   static const Color softGreen = Color(0xFFa7c957);     // Xanh lá thanh bình (active state)
//   static const Color lightBlue = Color(0xFFF1F8F5);      // Xanh dương dịu nhẹ (done micro habit)
//   static const Color softBlue = Color(0xFFE2F0EC);        // Xanh biển nhạt (outline done micro habbit)
//   static const Color warmEarth = Color(0xFFE6CCB2);     // Tone đất ấm áp
//   static const Color lightGreen = Color(0xFFd4e09b);      // Hồng pastel nhẹ nhàng
//
//   // Màu nền và bề mặt
//   static const Color background = Color(0xFFFAF9F5);    // Trắng kem tối giản
//   //static const Color surface = Color(0xFFFEFDFC);
//   static const Color surface = Colors.white;
//
//   // Màu chữ
//   static const Color textPrimary = Color(0xFF333333);   // Xám đậm (tránh dùng đen thuần để giảm mỏi mắt)
//   static const Color textSecondary = Color(0xFF7F8C8D); // Xám nhẹ cho sub-title

//Refactor:
import 'package:flutter/material.dart';

class AppColors {
  // Nền tảng (Backgrounds)
  static const Color backgroundLight = Color(0xFFF8F7F2); // Màu nền ấm áp chung của Profile
  static const Color backgroundLobby = Color(0xFFFAFAFA); // Màu nền trạm âm thanh
  static const Color cardBackground = Colors.white; // Thêm màu nền bề mặt thẻ
  static const Color bottomSheetBg = Colors.white;
  static const Color surface = Colors.white; // Thêm màu nền bề mặt thẻ //bỏ

  // Màu trạng thái Thói quen (Habit States)
  static const Color lightBlue = Color(0xFFF1F6F2);     // Nền nhạt khi hoàn thành (Tone Sage Light thay cho Blue gốc)
  static const Color softBlue = Color(0xFFE2ECE5);      // Viền nhạt khi hoàn thành
  static const Color sageGreen = Color(0xFF658560);     // Màu xanh rêu chính cho Icon/Text hoàn thành
  static const Color textMutedSage = Color(0xFF9CBCA9); // Màu chữ phụ khi hoàn thành

  // Màu thương hiệu chính (Brand Colors)
  static const Color primaryGreen = Color(0xFF5CA37B); // Màu xanh rêu lá cây
  static const Color primaryDarkGreen = Color(0xFF425A42); // Màu nút Hoàn tất
  static const Color deepGreen = Color(0xFF1E2E28); // Màu nút Play trạm âm thanh
  static const Color bgGreenLight = Color(0xFFEAEFE9);

  // Trạng thái Text & Neutral
  static const Color textMain = Color(0xFF3E3A35); // Chữ chính màu xám ấm đậm
  static const Color textDark = Color(0xFF222222); // Chữ tiêu đề Sound Lobby
  static const Color textMuted = Color(0xFF8A847C); // Chữ phụ màu xám ấm mờ
  static const Color textLightGrey = Colors.grey; // Chữ phụ mờ nhẹ
  static const Color borderLine = Color(0xFFDDD9D0); // Đường kẻ/Border nhạt
  //update habit
  static const Color borderLineLight = Color(0xFFF5F5F5); // Thay cho Colors.grey.shade100
  static const Color iconUnchecked = Color(0xFFBDBDBD);   // Thay cho Colors.grey.shade400

  // Trạng thái đặc biệt
  static const Color errorRed = Color(0xFFC85A5A);
  static const Color errorBg = Color(0xFFFCEFEF);
}
