import '../entities/habit.dart';

class GetSuggestedHabitsUseCase {
  List<Habit> execute(MoodType mood) {
    // Mock dữ liệu thói quen siêu nhỏ (Trong thực tế phần này sẽ gọi qua Repository)
    final allHabits = [
      // Tâm trạng: Mệt mỏi (Cần siêu ít năng lượng)
      const Habit(id: '1', title: 'Uống một ngụm nước ấm', duration: '30s', suitableMood: MoodType.tired),
      const Habit(id: '2', title: 'Nhắm mắt, thả lỏng vai', duration: '1 phút', suitableMood: MoodType.tired),
      const Habit(id: '3', title: 'Viết ra suy nghĩ về ngày hôm nay của bạn', duration: '2 phút', suitableMood: MoodType.tired),


      // Tâm trạng: Bình thường/Ổn
      const Habit(id: '4', title: 'Vươn vai và giãn cơ nhẹ', duration: '2 phút', suitableMood: MoodType.ok),
      const Habit(id: '5', title: 'Viết ra 1 điều tích cực hôm nay', duration: '3 phút', suitableMood: MoodType.ok),


      // Tâm trạng: Hào hứng (Sẵn sàng hành động)
      const Habit(id: '6', title: 'Tập thể dục', duration: '15 phút', suitableMood: MoodType.excited),
      const Habit(id: '7', title: 'Đọc 1 cuốn sách', duration: '15 phút', suitableMood: MoodType.excited),

      //action phù hợp với tất cả tâm trạng
      // --- Thói quen PHỔ QUÁT (Phù hợp với tất cả cảm xúc) ---
      const Habit(id: 'all_1', title: 'Ghé Trạm âm thanh: Nghe 1 bản nhạc', duration: '5 phút', suitableMood: MoodType.all, targetTab: 'audio'),
      const Habit(id: 'all_2', title: 'Ghé Nhà bạn đồng hành: Vuốt ve thú cưng', duration: '1 phút', suitableMood: MoodType.all, targetTab: 'pet'),
      const Habit(id: 'all_3', title: 'Check-in tâm trạng hằng ngày', duration: '30s', suitableMood: MoodType.all),
    ];

    // Lọc ra thói quen thỏa mãn: HOẶC khớp với mood được chọn, HOẶC là thói quen chung (all)
    return allHabits.where((habit) => habit.suitableMood == mood || habit.suitableMood == MoodType.all).toList();
  }
}