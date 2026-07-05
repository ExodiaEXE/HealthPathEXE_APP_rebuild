import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
//import 'package:intl/intl.dart';
import 'package:rebuild_healthapp/features/gratitude_journal/domain/entities/journal_entry.dart';
import '../providers/journal_provider.dart';

class JournalHistoryScreen extends ConsumerWidget {
  const JournalHistoryScreen({super.key});

  // Hàm chuyển đổi thứ sang tiếng Việt viết tắt giống UI mẫu
  String _getViWeekday(DateTime date) {
    switch (date.weekday) {
      case 1: return 'T2';
      case 2: return 'T3';
      case 3: return 'T4';
      case 4: return 'T5';
      case 5: return 'T6';
      case 6: return 'T7';
      default: return 'CN';
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pageIndex = ref.watch(historyPageProvider);
    final weeklyEntries = ref.watch(weeklyEntriesProvider);

    // Tiêu đề động đại diện cho phân trang tuần
    final String labelTuan = pageIndex == 0 ? 'TUẦN NÀY' : 'TUẦN TRƯỚC (${pageIndex} TUẦN)';

    return Scaffold(
      backgroundColor: const Color(0xFFFDFBF7),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF4A3B20), size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Hộp quà quá khứ',
          style: TextStyle(color: Color(0xFF4A3B20), fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🎁 THẺ THÔNG ĐIỆP GỢI Ý (Màu vàng nhạt góc trên)
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF7E6),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: const BoxDecoration(color: Color(0xFFFFEAA7), shape: BoxShape.circle),
                      child: const Text('🎁', style: TextStyle(fontSize: 22)),
                    ),
                    const SizedBox(width: 14),
                    const Expanded(
                      child: Text(
                        'Bạn có nhớ ngày này tuần trước bạn đã cảm thấy hạnh phúc vì điều gì không?',
                        style: TextStyle(color: Color(0xFF5D4037), fontSize: 14, fontWeight: FontWeight.w500, height: 1.4),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // 📑 TIÊU ĐỀ CHỈ SỐ TUẦN HIỆN TẠI
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
              child: Text(
                labelTuan,
                style: TextStyle(color: Colors.grey.shade600, fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 1.1),
              ),
            ),

            // 📜 DANH SÁCH NHẬT KÝ THEO TUẦN (PHÂN TRANG KHÔNG LO GIẬT LAG)
            Expanded(
              child: weeklyEntries.isEmpty
                  ? Center(
                child: Text(
                  'Không có nhật ký nào trong khoảng thời gian này.',
                  style: TextStyle(color: Colors.grey.shade500, fontSize: 14),
                ),
              )
                  : ListView.builder(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                itemCount: weeklyEntries.length,
                itemBuilder: (context, index) {
                  final entry = weeklyEntries[index];

                  return Padding(
                    //padding: const EdgeInsets.bottom(16.0),
                    padding: const EdgeInsets.all(16.0),
                    child: IntrinsicHeight( // Giúp thanh vạch chia dọc căn đều chiều cao item
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // CỘT TRÁI: HIỂN THỊ NGÀY THÁNG THỜI GIAN
                          SizedBox(
                            width: 45,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  entry.createdAt.day.toString().padLeft(2, '0'),
                                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF4A3B20)),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  _getViWeekday(entry.createdAt),
                                  style: TextStyle(fontSize: 13, color: Colors.grey.shade500, fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),

                          // VẠCH CHIA DỌC (VERTICAL DIVIDER)
                          VerticalDivider(color: Colors.grey.shade300, thickness: 1, indent: 4, endIndent: 12),
                          const SizedBox(width: 8),

                          // CỘT PHẢI: THẺ NỘI DUNG CHI TIẾT NHẬT KÝ
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: const Color(0xFFF1EDE4), width: 1.5),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Row icon đại diện cho kiểu dữ liệu (Viết, Ảnh, Ghi âm)
                                  Row(
                                    children: [
                                      Icon(_getIconForType(entry.inputType), size: 16, color: Colors.grey),
                                      const SizedBox(width: 6),
                                      Text(
                                        _getLabelForType(entry.inputType),
                                        style: const TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w500),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),

                                  // Hiển thị tiêu đề (nếu có dữ liệu)
                                  if (entry.title.isNotEmpty) ...[
                                    Text(
                                      entry.title,
                                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF4A3B20)),
                                    ),
                                    const SizedBox(height: 4),
                                  ],

                                  // Nội dung text chính
                                  if (entry.textContent.isNotEmpty)
                                    Text(
                                      entry.textContent,
                                      style: const TextStyle(fontSize: 14, color: Color(0xFF5D4037), height: 1.4),
                                    ),

                                  // Hiển thị thumbnail nếu nhật ký là HÌNH ẢNH
                                  if (entry.inputType == JournalInputType.image && entry.mediaPath != null) ...[
                                    const SizedBox(height: 12),
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: Image.file(
                                        File(entry.mediaPath!),
                                        width: double.infinity,
                                        height: 100,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // 🎛️ KHU VỰC THANH ĐIỀU KHIỂN PHÂN TRANG (PAGINATION BAR)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: Color(0xFFEFECE6))),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Nút chuyển sang tuần cũ hơn (Tăng pageIndex)
                  TextButton.icon(
                    onPressed: () => ref.read(historyPageProvider.notifier).state++,
                    icon: const Icon(Icons.arrow_back_ios_rounded, size: 16),
                    label: const Text('Tuần trước'),
                    style: TextButton.styleFrom(foregroundColor: const Color(0xFF6B5328)),
                  ),

                  Text(
                    'Trang ${pageIndex + 1}',
                    style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF4A3B20)),
                  ),

                  // Nút tiến về tuần mới hơn (Giảm pageIndex về 0), khóa nút nếu đang ở tuần này
                  TextButton.icon(
                    onPressed: pageIndex > 0
                        ? () => ref.read(historyPageProvider.notifier).state--
                        : null,
                    icon: const Text('Tuần sau'),
                    label: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                    style: TextButton.styleFrom(foregroundColor: const Color(0xFF6B5328)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Hàm bổ trợ lấy Icon tương ứng theo loại dữ liệu đầu vào
  IconData _getIconForType(JournalInputType type) {
    switch (type) {
      case JournalInputType.image: return Icons.image_outlined;
      case JournalInputType.audio: return Icons.mic_none_rounded;
      default: return Icons.edit_note_rounded;
    }
  }

  // Hàm bổ trợ dịch nhãn hiển thị loại dữ liệu đầu vào
  String _getLabelForType(JournalInputType type) {
    switch (type) {
      case JournalInputType.image: return 'Ảnh';
      case JournalInputType.audio: return 'Ghi âm';
      default: return 'Viết';
    }
  }
}