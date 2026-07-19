import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart'; // 🔥 1. BẮT BUỘC: Dùng GoRouter để đồng bộ hệ thống
import 'package:rebuild_healthapp/routes/app_router.dart'; // 🔥 2. Import hằng số tuyến đường tập trung

class VentingSpaceCard extends StatelessWidget {
  const VentingSpaceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Material(
        color: const Color(0xFF1E222B), // Đưa màu nền huyền bí vào Material để kích hoạt hiệu ứng Ripple chuẩn
        child: InkWell(
          // 🔥 REFACTOR UX: Biến TOÀN BỘ thẻ thành vùng bấm, phản hồi ngay lập tức khi chạm
          onTap: () => context.push(AppRoutes.privateSpace),
          splashColor: const Color(0xFF2D3341).withOpacity(0.4), // Hiệu ứng loang mờ trầm ấm hợp tone màu tối
          highlightColor: Colors.transparent,
          child: Stack(
            children: [
              // Khối nội dung chính của thẻ xả stress
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Icon Đám mây
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2D3341),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      //child: const Icon(Icons.cloud_queue_rounded, color: Colors.blueGrey, size: 22),
                      child: const Hero(
                        tag: 'journal_moon_icon_hero',
                        child: Icon(Icons.cloud_queue_rounded, color: Colors.blueGrey, size: 22),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Tiêu đề
                    const Text(
                      'Không gian xả stress',
                      style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),

                    // Lời mô tả xoa dịu
                    const Text(
                      'Viết ra rồi thả đi — những gì bạn ghi ở đây sẽ không được lưu lại. Tuyệt đối an toàn.',
                      style: TextStyle(color: Colors.white60, fontSize: 13, height: 1.4),
                    ),
                    const SizedBox(height: 24),

                    // Thanh trạng thái an toàn & Nút chỉ hướng dưới đáy
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Biểu tượng Khiên bảo mật
                        Row(
                          children: [
                            Icon(Icons.shield_outlined, color: Colors.white.withOpacity(0.25), size: 16),
                            const SizedBox(width: 6),
                            Text(
                              'Hoàn toàn riêng tư',
                              style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 13, fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),

                        // 🔥 REFACTOR UX: Gỡ bỏ InkWell cục bộ cũ để tránh xung đột cử chỉ (Gesture Conflict)
                        // Biến icon mũi tên thành một điểm chạm thị giác tinh tế
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: const BoxDecoration(
                            color: Color(0xFF2D3341),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.arrow_forward_rounded, color: Colors.white70, size: 18),
                        ),
                      ],
                    )
                  ],
                ),
              ),

              // Vòng tròn trang trí nghệ thuật ở góc dưới bên trái
              Positioned(
                bottom: -40,
                left: -20,
                child: CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.black.withOpacity(0.15),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}