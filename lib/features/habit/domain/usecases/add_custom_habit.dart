import '../entities/habit.dart';
import '../repositories/habit_repository.dart';

class AddCustomHabitUseCase {
  final HabitRepository _repository;

  AddCustomHabitUseCase(this._repository);

  Future<Habit> execute({
    required String title,
    required String emoji,
    required int durationInMinutes,
    required MoodType mood,
  }) async {
    // Logic nghiệp vụ (Business Logic) nằm tập trung tại đây
    final newHabit = Habit(
      id: 'custom_${DateTime.now().millisecondsSinceEpoch}', // Sinh ID
      title: title,
      duration: '$durationInMinutes phút', // Format chuỗi hiển thị
      suitableMood: mood,
      isCompleted: false,
      customEmoji: emoji,
    );

    // Ra lệnh cho Repository lưu lại xuống bộ nhớ (Local/Cloud)
    await _repository.saveCustomHabit(newHabit);

    return newHabit;
  }
}