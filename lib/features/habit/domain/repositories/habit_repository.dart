import '../entities/habit.dart';

abstract class HabitRepository {
  List<Habit> getSuggestedHabits(MoodType mood);
  Future<void> saveCustomHabit(Habit habit); // Thêm hàm lưu trữ
}