import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/habit_provider.dart';

// Import các thành phần widget sạch sẽ
import '../widgets/create_habit_widget.dart'; // Đảm bảo tệp này chứa class CreateHabitBottomSheet
import '../widgets/mood_selector_widget.dart';
import '../widgets/habit_item_card.dart';
import '../widgets/habit_progress_navigation_bar.dart';

class HabitScreen extends ConsumerWidget {
  const HabitScreen({super.key});

  /// 🔥 REFACTOR CLEAN CODE: Trích xuất logic hiển thị BottomSheet ra khỏi cây thư mục Widget chính.
  /// Giúp hàm build() cực kỳ ngắn gọn và tập trung hoàn toàn vào giao diện nền.
  void _showCreateHabitSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // Cho phép biểu mẫu đẩy cao lên khi bàn phím ảo xuất hiện
      backgroundColor: Colors.transparent, // Giúp bo góc mượt mà dựa trên cấu hình widget con
      barrierColor: Colors.black.withValues(alpha: 0.4), // Làm mờ nhẹ phần nền phía sau để tạo chiều sâu UX
      builder: (context) => const CreateHabitBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final habitState = ref.watch(habitScreenProvider);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.backgroundLobby,
      body: SafeArea(
        child: Padding(

          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Thói quen siêu nhỏ', style: textTheme.labelMedium),
              const SizedBox(height: 4),
              Text('Ngày hôm nay của bạn thế nào?', style: textTheme.headlineLarge),
              const SizedBox(height: 24),

              // 1. Khu vực chọn Mood khảo sát nhanh
              const MoodSelectorWidget(),
              const SizedBox(height: 40),

              // 2. Khu vực hiển thị danh sách công việc đề xuất
              Expanded(
                child: habitState.selectedMood != null
                    ? _buildHabitList(habitState, textTheme)
                    : _buildEmptyState(textTheme),
              ),
            ],
          ),
        ),
      ),

      // Nút hành động nổi kích hoạt biểu mẫu nhập liệu
      floatingActionButton: FloatingActionButton(
        shape: const CircleBorder(),
        backgroundColor: AppColors.primaryGreen,
        foregroundColor: AppColors.surface,
        elevation: 4,
        onPressed: () => _showCreateHabitSheet(context), // Gọi hàm phụ trách riêng biệt
        child: const Icon(Icons.add, size: 28),
      ),

      // Thanh tiến độ cố định ở đáy màn hình
      bottomNavigationBar: const HabitProgressNavigationBar(),
    );
  }

  /// Khối giao diện danh sách thói quen khi đã chọn Mood
  Widget _buildHabitList(dynamic habitState, TextTheme textTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Thói quen siêu nhỏ cho bạn:', style: textTheme.bodyLarge),
        const SizedBox(height: 12),
        Expanded(
          child: ListView.builder(
            physics: const BouncingScrollPhysics(),
            itemCount: habitState.dailyToDos.length,
            itemBuilder: (context, index) {
              final habit = habitState.dailyToDos[index];
              return HabitItemCard(habit: habit);
            },
          ),
        ),
      ],
    );
  }

  /// Khối giao diện thông báo trạng thái trống
  Widget _buildEmptyState(TextTheme textTheme) {
    return Center(
      child: Text(
        'Hãy chọn một trạng thái năng lượng phía trên\nđể nhận các gợi ý chữa lành nhẹ nhàng.',
        textAlign: TextAlign.center,
        style: textTheme.bodyLarge?.copyWith(height: 1.5),
      ),
    );
  }
}