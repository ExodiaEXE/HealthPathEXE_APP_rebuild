enum MoodType { tired, ok, excited , all}

class Habit {
  final String id;
  final String title;
  final String duration; // Ví dụ: "1 phút", "3 phút"
  final MoodType suitableMood;
  final bool isCompleted;
  final String? targetTab; // Thêm trường này để điều hướng sang tính năng khác nếu cần (Ví dụ: 'audio', 'pet')
  final String? customEmoji; // Thêm thuộc tính này để nhận emoji tự chọn

  const Habit({
    required this.id,
    required this.title,
    required this.duration,
    required this.suitableMood,
    this.isCompleted = false,
    this.targetTab,
    this.customEmoji,
  });

  // Hàm sao chép để cập nhật trạng thái toggle (bất biến - immutable)
  Habit copyWith({bool? isCompleted}) {
    return Habit(
      id: id,
      title: title,
      duration: duration,
      suitableMood: suitableMood,
      isCompleted: isCompleted ?? this.isCompleted,
      customEmoji: customEmoji,
    );
  }

}

// 🔥 REFACTOR: Đưa logic hiển thị Emoji về đúng tầng Domain dưới dạng Extension
extension HabitExtension on Habit {
  String get iconEmoji {
    if (customEmoji != null) return customEmoji!;

    switch (id) {
      case '1': return '🍵';
      case '2': return '🧘';
      case '3': return '📝';
      case '4': return '🤸';
      case '5': return '🧘';
      case '6': return '🏋🏻‍♀️';
      case '7': return '📖';
      case 'all_1': return '🎵';
      case 'all_2': return '🐾';
      case 'all_3': return '😘';
      default: return '🌱';
    }
  }
}