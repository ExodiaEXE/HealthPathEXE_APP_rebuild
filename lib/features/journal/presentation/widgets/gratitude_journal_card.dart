import 'package:flutter/material.dart';
import '../../../gratitude_journal/presentation/screens/gratitude_journal_screen.dart'; // Đảm bảo đúng đường dẫn import của bạn

class GratitudeJournalCard extends StatelessWidget {
  const GratitudeJournalCard({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Stack(
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            color: const Color(0xFFFBF4E4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3E5C8),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(Icons.wb_sunny_rounded, color: Color(0xFFB38F4F), size: 22),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Nhật ký biết ơn',
                  style: TextStyle(color: Color(0xFF4A3B20), fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Ghi lại ánh sáng nhỏ của ngày hôm nay — một món ăn, một nụ cười, một khoảnh khắc bình yên.',
                  style: TextStyle(color: Color(0xFF7A684D), fontSize: 13, height: 1.4),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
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
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const GratitudeJournalScreen()),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: const BoxDecoration(
                          color: Color(0xFFEADBB9),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.arrow_forward_rounded, color: Color(0xFF4A3B20), size: 18),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
          Positioned(
            top: -30,
            right: -30,
            child: CircleAvatar(
              radius: 60,
              backgroundColor: const Color(0xFFF5EAD2).withValues(alpha: 0.5),
            ),
          ),
        ],
      ),
    );
  }
}