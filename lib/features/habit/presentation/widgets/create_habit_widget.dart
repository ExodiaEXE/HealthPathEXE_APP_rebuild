import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rebuild_healthapp/core/theme/app_colors.dart';
import 'package:rebuild_healthapp/core/theme/app_theme.dart';

import '../providers/habit_provider.dart';

class CreateHabitBottomSheet extends StatefulWidget {
  const CreateHabitBottomSheet();

  @override
  State<CreateHabitBottomSheet> createState() => _CreateHabitBottomSheetState();
}

class _CreateHabitBottomSheetState extends State<CreateHabitBottomSheet> {
  final TextEditingController _textController = TextEditingController();
  String _selectedEmoji = '🍵'; // Emoji mặc định được chọn ban đầu
  double _durationValue = 3.0;   // Thời lượng mặc định ban đầu (3 phút)

  // Danh sách các emoji chữa lành, nhẹ nhàng để người dùng lựa chọn
  final List<String> _emojiOptions = ['🍵', '🧘', '🤸', '💧', '📝', '🚶', '🍏', '🛌', '📚'];

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    // Sử dụng Padding kết hợp MediaQuery để đẩy giao diện lên khi bàn phím ảo xuất hiện
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        decoration: const BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)), // Bo góc sâu cực mềm mại
        ),
        padding: const EdgeInsets.all(28.0),
        //mainAxisSize: MainAxisSize.min, // Tự động co giãn theo chiều cao nội dung
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Thanh gạch nhỏ định vị trên cùng (Drag Handle)
            Center(
              child: Container(
                width: 45,
                height: 5,
                decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(10)),
              ),
            ),
            const SizedBox(height: 24),
            Text('Tạo thói quen siêu nhỏ mới', style: textTheme.titleMedium),
            const SizedBox(height: 20),

            // 1. KHU VỰC CHỌN EMOJI
            Text('Chọn biểu tượng:', style: textTheme.labelMedium),
            const SizedBox(height: 10),
            SizedBox(
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _emojiOptions.length,
                itemBuilder: (context, index) {
                  final emoji = _emojiOptions[index];
                  final isSelected = _selectedEmoji == emoji;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedEmoji = emoji),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.symmetric(horizontal: 6),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.lightBlue : Colors.transparent,
                        shape: BoxShape.circle,
                        border: Border.all(color: isSelected ? AppColors.primaryGreen : Colors.transparent, width: 2),
                      ),
                      child: Text(emoji, style: textTheme.titleLarge),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),

            // 2. KHU VỰC NHẬP TÊN HABIT ĐÍNH KÈM EMOJI ĐÃ CHỌN
            // Text('Tên thói quen:', style: textTheme.labelMedium),
            // const SizedBox(height: 10),
            // TextField(
            //   controller: _textController,
            //   autofocus: false,
            //   maxLength: 40,
            //   decoration: InputDecoration(
            //     hintText: 'Nhập tên thói quen...',
            //     hintStyle: textTheme.labelMedium,
            //     // 1. Đổi sang dùng prefix (Xóa hoàn toàn prefixIcon và prefixIconConstraints cũ)
            //     prefix: Padding(
            //       padding: const EdgeInsets.only(right: 12.0), // Tạo khoảng cách với text nhập
            //       child: Text(_selectedEmoji, style: const TextStyle(fontSize: 22)),
            //     ),
            //     counterText: '',
            //     filled: true,
            //     fillColor: AppColors.cardBackground,
            //     border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none),
            //     focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: const BorderSide(color: AppColors.primaryGreen, width: 1.5)),
            //   ),
            // ),
            // 2. KHU VỰC NHẬP TÊN HABIT ĐÍNH KÈM EMOJI ĐÃ CHỌN
            Text('Tên thói quen:', style: textTheme.labelMedium),
            const SizedBox(height: 10),
            Row(
              children: [
                // 🆕 Khối hiển thị Emoji nổi bật bên ngoài ô nhập liệu
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100, // Hoặc AppColors.cardLight tùy theo theme của bạn
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Text(_selectedEmoji, style: const TextStyle(fontSize: 24)),
                ),
                const SizedBox(width: 12),

                // Ô nhập liệu kế bên chiếm trọn phần diện tích còn lại
                Expanded(
                  child: TextField(
                    controller: _textController,
                    autofocus: false,
                    maxLength: 40,
                    decoration: InputDecoration(
                      hintText: 'Nhập tên thói quen...',
                      hintStyle: textTheme.labelMedium,
                      counterText: '',
                      filled: true,
                      fillColor: AppColors.cardBackground,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: const BorderSide(color: AppColors.primaryGreen, width: 1.5),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // 3. SLIDER CẤU HÌNH THỜI LƯỢNG
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Thời lượng thực hiện:', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.grey)),
                Text('${_durationValue.round()} phút', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF5CA37B))),
              ],
            ),
            Slider(
              value: _durationValue,
              min: 1,
              max: 15,
              divisions: 14,
              activeColor: const Color(0xFF5CA37B),
              inactiveColor: const Color(0xFFE2F0EC),
              onChanged: (value) => setState(() => _durationValue = value),
            ),
            const SizedBox(height: 24),

            // 4. NÚT TẠO HABIT
            Consumer(
              builder: (context, ref, child) {
                return SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF5CA37B),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    ),
                    onPressed: () {
                      final title = _textController.text.trim();
                      if (title.isNotEmpty) {
                        // Gọi provider để thêm habit mới vào state toàn cục
                        ref.read(habitScreenProvider.notifier).addCustomHabit(title, _selectedEmoji, _durationValue.round());
                        Navigator.pop(context); // Tự động đóng sheet sau khi tạo thành công
                      }
                    },
                    child: const Text('Tạo habit', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}