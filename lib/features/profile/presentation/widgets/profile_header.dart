import 'dart:io';
import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  final String avatarUrl;
  final String? localImagePath; // Đường dẫn ảnh cục bộ sau khi chọn từ máy
  final String name;
  final String journeyDays;
  final VoidCallback onEditProfileTap; // Nút chỉnh sửa hồ sơ phía dưới
  final VoidCallback onAvatarEditTap;  // Nút cây bút xanh sửa avatar

  const ProfileHeader({
    super.key,
    required this.avatarUrl,
    this.localImagePath,
    required this.name,
    required this.journeyDays,
    required this.onEditProfileTap,
    required this.onAvatarEditTap,
  });

  @override
  Widget build(BuildContext context) {
    // Kiểm tra xem nên hiển thị ảnh từ Mạng (Url) hay ảnh Cục bộ (File) vừa chọn
    ImageProvider avatarImage;
    if (localImagePath != null && localImagePath!.isNotEmpty) {
      avatarImage = FileImage(File(localImagePath!));
    } else {
      avatarImage = NetworkImage(avatarUrl);
    }

    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 4),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Colors.grey.shade200,
                backgroundImage: avatarImage, // Hiển thị ảnh động theo trạng thái
              ),
            ),
            // 🟢 NÚT CÂY BÚT XANH LÁ
            GestureDetector(
              onTap: onAvatarEditTap, // Bắn sự kiện ra ngoài Screen xử lý
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  color: Color(0xFF658560),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.edit, color: Colors.white, size: 16),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          name,
          style: const TextStyle(color: Color(0xFF3E3A35), fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          journeyDays,
          style: const TextStyle(color: Color(0xFF8A847C), fontSize: 14),
        ),
        const SizedBox(height: 16),
        OutlinedButton(
          onPressed: onEditProfileTap,
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color(0xFF3E3A35),
            side: const BorderSide(color: Color(0xFFDDD9D0)),
            shape: const StadiumBorder(),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
          ),
          child: const Text('Chỉnh sửa hồ sơ', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
        ),
      ],
    );
  }
}