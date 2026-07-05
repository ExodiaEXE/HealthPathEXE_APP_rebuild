import 'package:flutter/material.dart';
import '../../../venting_space/presentation/screens/venting_space_screen.dart';
// Đảm bảo đúng đường dẫn import của bạn

class VentingSpaceCard extends StatelessWidget {
  const VentingSpaceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Stack(
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            color: const Color(0xFF1E222B),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2D3341),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(Icons.cloud_queue_rounded, color: Colors.blueGrey, size: 22),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Không gian xả stress',
                  style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Viết ra rồi thả đi — những gì bạn ghi ở đây sẽ không được lưu lại. Tuyệt đối an toàn.',
                  style: TextStyle(color: Colors.white60, fontSize: 13, height: 1.4),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.shield_outlined, color: Colors.white.withValues(alpha: 0.25), size: 16),
                        const SizedBox(width: 6),
                        Text(
                          'Hoàn toàn riêng tư',
                          style: TextStyle(color: Colors.white.withValues(alpha: 0.4), fontSize: 13, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const VentingSpaceScreen()),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: const BoxDecoration(
                          color: Color(0xFF2D3341),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.arrow_forward_rounded, color: Colors.white70, size: 18),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
          Positioned(
            bottom: -40,
            left: -20,
            child: CircleAvatar(
              radius: 50,
              backgroundColor: Colors.black.withValues(alpha: 0.15),
            ),
          ),
        ],
      ),
    );
  }
}