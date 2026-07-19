import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart'; // 🔥 1. BẮT BUỘC: Dùng GoRouter thay cho Navigator cũ
import '../../../../routes/app_router.dart'; // 🔥 2. Import hằng số tuyến đường tập trung

class GratitudeJournalCard extends StatelessWidget {
  const GratitudeJournalCard({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Material(
        color: const Color(0xFFFBF4E4), // Đưa màu nền vào Material để hiệu ứng gợn sóng (Ripple) hiển thị chuẩn
        child: InkWell(
          // 🔥 REFACTOR UX: Cấu hình phản hồi chạm cho TOÀN BỘ thớ thịt của thẻ
          onTap: () => context.push(AppRoutes.lightDiary),
          splashColor: const Color(0xFFEADBB9).withOpacity(0.3), // Hiệu ứng loang màu nhẹ nhàng khi chạm
          highlightColor: Colors.transparent,
          child: Stack(
            children: [
              // Khối nội dung chính bên trong thẻ
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Icon Mặt trời (Nhật ký ánh sáng)
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3E5C8),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      // child: const Icon(Icons.wb_sunny_rounded, color: Color(0xFFB38F4F), size: 22),
                      // 🔥 BỌC THÊM WIDGET HERO VỚI MỘT TAG DUY NHẤT
                      child: const Hero(
                        tag: 'journal_sun_icon_hero',
                        child: Icon(Icons.wb_sunny_rounded, color: Color(0xFFB38F4F), size: 22),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Tiêu đề tính năng
                    const Text(
                      'Nhật ký biết ơn',
                      style: TextStyle(color: Color(0xFF4A3B20), fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),

                    // Mô tả ngắn gọn
                    const Text(
                      'Ghi lại ánh sáng nhỏ của ngày hôm nay — một món ăn, một nụ cười, một khoảnh khắc bình yên.',
                      style: TextStyle(color: Color(0xFF7A684D), fontSize: 13, height: 1.4),
                    ),
                    const SizedBox(height: 24),

                    // Thanh thông tin Streak & Nút chỉ hướng ở đáy thẻ
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Chuỗi ngày liên tiếp (Streak)
                        const Row(
                          children: [
                            Text('🔥', style: TextStyle(fontSize: 14)),
                            SizedBox(width: 4),
                            Text(
                              '6 ngày liên tiếp',
                              style: TextStyle(color: Color(0xFFB38F4F), fontSize: 13, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),

                        // 🔥 REFACTOR UX: Loại bỏ InkWell cục bộ tại đây để tránh lỗi nuốt sự kiện (Nested Gestures)
                        // Giờ đây nó đóng vai trò là một "Visual Indicator" (Dấu hiệu nhận biết có thể bấm được)
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: const BoxDecoration(
                            color: Color(0xFFEADBB9),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.arrow_forward_rounded, color: Color(0xFF4A3B20), size: 18),
                        ),
                      ],
                    )
                  ],
                ),
              ),

              // Vòng tròn trang trí nghệ thuật ở góc trên bên phải
              Positioned(
                top: -30,
                right: -30,
                child: CircleAvatar(
                  radius: 60,
                  backgroundColor: const Color(0xFFF5EAD2).withOpacity(0.5),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}