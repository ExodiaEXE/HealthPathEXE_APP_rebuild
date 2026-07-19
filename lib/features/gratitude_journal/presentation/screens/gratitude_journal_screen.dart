import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:rebuild_healthapp/core/theme/app_colors.dart';
import 'package:rebuild_healthapp/features/gratitude_journal/presentation/screens/journal_history_screen.dart';
import 'package:rebuild_healthapp/routes/app_router.dart';
import '../providers/journal_provider.dart';
import '../widgets/prompt_card.dart';
import '../widgets/entry_input_zone.dart';
import '../widgets/input_type_selector.dart';
import '../widgets/save_button.dart'; // <--- Import widget SaveButton vừa tạo

class GratitudeJournalScreen extends ConsumerWidget {
  const GratitudeJournalScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Cơ chế lắng nghe Hộp quà quá khứ (Memory Recall) tròn 7 ngày trước
    //ref.listen(memoryRecallProvider, (previous, next) {
      // if (next != null) {
      //   WidgetsBinding.instance.addPostFrameCallback((_) {
      //     ScaffoldMessenger.of(context).showSnackBar(
      //       SnackBar(
      //         content: Text('🎁 Hộp quà quá khứ: Ngày này tuần trước bạn đã viết: "${next.textContent}"'),
      //         duration: const Duration(seconds: 6),
      //         backgroundColor: const Color(0xFF6B5328),
      //         behavior: SnackBarBehavior.floating,
      //       ),
      //     );
      //   });
      // }
    //});

    return Scaffold(
      // backgroundColor: const Color(0xFFFDFBF7), // Nền ấm áp đồng bộ toàn app
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF4A3B20), size: 20),
          onPressed: () => context.pop(),
        ),

        // title: const Text(
        //   'Nhật ký biết ơn',
        //   style: TextStyle(color: Color(0xFF4A3B20), fontWeight: FontWeight.bold, fontSize: 18),
        // ),
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 🔥 ĐÓN NHẬN HERO TRÙNG KHỚP TAG TỪ CARD BAY SANG
            Hero(
              tag: 'journal_sun_icon_hero',
              child: Icon(Icons.wb_sunny_rounded, color: Color(0xFFB38F4F), size: 20),
            ),
            SizedBox(width: 8),
            Text(
              'Nhật ký biết ơn',
              style: TextStyle(color: Color(0xFF4A3B20), fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ],
        ),
        centerTitle: true,
        // ✨ THÊM ICON BÊN PHẢI TẠI ĐÂY
        actions: [
          IconButton(
            icon: const Icon(Icons.book_rounded, color: Color(0xFF4A3B20), size: 24), // Icon quyển sổ nhật ký như hình 49f8d1
            onPressed: () => context.push(AppRoutes.journalHistory),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: const SafeArea(
        child: Column(
          children: [
            // ─── PHẦN 1: KHU VỰC CUỘN NỘI DUNG (NỞ THOẢI MÁI KHÔNG LO LỖI) ───
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(), // Hiệu ứng cuộn mượt mà mọng nước
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
                child: Column(
                  children: const [
                    PromptCard(),         // Thẻ câu hỏi hôm nay
                    SizedBox(height: 20),
                    EntryInputZone(),     // Vùng nhập liệu (Chữ/Ảnh preview/Audio record)
                  ],
                ),
              ),
            ),

            // ─── PHẦN 2: CỤM CHỨC NĂNG GHIM CHẶT DƯỚI ĐÁY (STICKY BOTTOM) ───
            // Cụm này sẽ đứng im tuyệt đối, không bị dịch chuyển khi bàn phím lên hoặc chữ dài ra
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  InputTypeSelector(),    // Thanh chọn tab đa phương tiện
                  SizedBox(height: 16),
                  SaveButton(),           // Nút Lưu khoảnh khắc vừa tách riêng ở Bước 1
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}