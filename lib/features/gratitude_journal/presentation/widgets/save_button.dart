import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/journal_provider.dart';

class SaveButton extends ConsumerWidget {
  const SaveButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Theo dõi trạng thái form để quyết định active hay de-active nút
    final formState = ref.watch(journalFormProvider);

    // Điều kiện kích hoạt: Có nhập chữ HOẶC có đính kèm file (ảnh/audio)
    final isEnabled = formState.text.isNotEmpty || formState.mediaPath != null;

    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: isEnabled ? AppColors.primaryGreen : const Color(0xFFE3DFD5),
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        icon: Icon(
            Icons.check_rounded,
            color: isEnabled ? Colors.white : Colors.grey.shade500
        ),
        label: Text(
          'Lưu lại khoảnh khắc',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: isEnabled ? Colors.white : Colors.grey.shade500,
          ),
        ),
        onPressed: isEnabled
            ? () {
          // 1. Đóng gói dữ liệu lưu vào danh sách nhật ký
          ref.read(journalListProvider.notifier).addEntry(formState);

          // 2. Lấy câu hỏi ngẫu nhiên mới cho ngày tiếp theo
          final nextPrompt = ref.read(journalListProvider.notifier).getRandomPrompt();

          // 3. Gọi hàm reset form từ Notifier (đã xử lý lỗi kẹt ảnh/audio)
          ref.read(journalFormProvider.notifier).resetForm(nextPrompt);

          // 4. Bắn SnackBar thông báo ngọt ngào cho người dùng
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('✨ Đã gom thêm 1 tia sáng vào hộp ký ức!'),
              backgroundColor: AppColors.primaryGreen,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
            : null, // Trả về null nếu không có nội dung nhập -> Tự động vô hiệu hóa nút
      ),
    );
  }
}