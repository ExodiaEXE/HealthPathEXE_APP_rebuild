// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../domain/entities/habit.dart';
// import '../../domain/usecases/get_suggested_habits.dart';
//
// // Định nghĩa State chứa dữ liệu của màn hình Habit Tracker
// class HabitScreenState {
//   final MoodType? selectedMood;
//   final List<Habit> dailyToDos;
//
//   HabitScreenState({this.selectedMood, this.dailyToDos = const []});
//
//   HabitScreenState copyWith({MoodType? selectedMood, List<Habit>? dailyToDos}) {
//     return HabitScreenState(
//       selectedMood: selectedMood ?? this.selectedMood,
//       dailyToDos: dailyToDos ?? this.dailyToDos,
//     );
//   }
// }
//
// // StateNotifier quản lý các hành động (Event) từ UI
// class HabitScreenNotifier extends StateNotifier<HabitScreenState> {
//   final GetSuggestedHabitsUseCase _getSuggestedHabitsUseCase;
//
//   HabitScreenNotifier(this._getSuggestedHabitsUseCase) : super(HabitScreenState());
//
//   // Hành động 1: Người dùng chọn tâm trạng -> Gợi ý và tự động điền vào ToDo list ngày hôm đó
//   void selectMood(MoodType mood) {
//     final suggestions = _getSuggestedHabitsUseCase.execute(mood);
//     state = state.copyWith(
//       selectedMood: mood,
//       dailyToDos: suggestions,
//     );
//   }
//
//   // Hành động 2: Check/Uncheck thói quen
//   void toggleHabit(String habitId) {
//     final updatedList = state.dailyToDos.map((habit) {
//       if (habit.id == habitId) {
//         return habit.copyWith(isCompleted: !habit.isCompleted);
//       }
//       return habit;
//     }).toList();
//
//     state = state.copyWith(dailyToDos: updatedList);
//   }
// }
//
// // Khởi tạo Provider để UI "lắng nghe"
// final getSuggestedHabitsUseCaseProvider = Provider((ref) => GetSuggestedHabitsUseCase());
//
// final habitScreenProvider = StateNotifierProvider<HabitScreenNotifier, HabitScreenState>((ref) {
//   final useCase = ref.watch(getSuggestedHabitsUseCaseProvider);
//   return HabitScreenNotifier(useCase);
// });
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Import các thành phần thuộc lớp Domain
import '../../domain/entities/habit.dart';
import '../../domain/repositories/habit_repository.dart';
import '../../domain/usecases/get_suggested_habits.dart';
import '../../domain/usecases/add_custom_habit.dart';

/// Class quản lý trạng thái giao diện của màn hình Habit Tracker
class HabitScreenState {
  final MoodType? selectedMood;
  final List<Habit> dailyToDos;

  HabitScreenState({
    this.selectedMood,
    this.dailyToDos = const [],
  });

  HabitScreenState copyWith({
    MoodType? selectedMood,
    List<Habit>? dailyToDos,
  }) {
    return HabitScreenState(
      selectedMood: selectedMood ?? this.selectedMood,
      dailyToDos: dailyToDos ?? this.dailyToDos,
    );
  }
}

/// StateNotifier tiếp nhận sự kiện từ UI và điều phối luồng nghiệp vụ thông qua các UseCase
class HabitScreenNotifier extends StateNotifier<HabitScreenState> {
  final GetSuggestedHabitsUseCase _getSuggestedHabitsUseCase;
  final AddCustomHabitUseCase _addCustomHabitUseCase;

  HabitScreenNotifier(
      this._getSuggestedHabitsUseCase,
      this._addCustomHabitUseCase,
      ) : super(HabitScreenState());

  /// Người dùng chọn tâm trạng -> Lọc danh sách thói quen phù hợp
  void selectMood(MoodType mood) {
    final suggestions = _getSuggestedHabitsUseCase.execute(mood);
    state = state.copyWith(
      selectedMood: mood,
      dailyToDos: suggestions,
    );
  }

  /// Bấm hoàn thành/hủy hoàn thành một routine
  void toggleHabit(String habitId) {
    final updatedList = state.dailyToDos.map((habit) {
      if (habit.id == habitId) {
        return habit.copyWith(isCompleted: !habit.isCompleted);
      }
      return habit;
    }).toList();

    state = state.copyWith(dailyToDos: updatedList);
  }

  /// Tạo một thói quen siêu nhỏ tùy biến thông qua UseCase của tầng Domain
  Future<void> addCustomHabit(String title, String emoji, int durationInMinutes) async {
    //final currentMood = state.selectedMood ?? MoodType.all;

    // Thực thi nghiệp vụ thông qua UseCase
    final newHabit = await _addCustomHabitUseCase.execute(
      title: title,
      emoji: emoji,
      durationInMinutes: durationInMinutes,
      mood: MoodType.all,
    );

    // Cập nhật State để UI tự động re-render
    state = state.copyWith(
      dailyToDos: [...state.dailyToDos, newHabit],
    );
  }
}

// =============================================================================
// KHỞI TẠO CÁC PROVIDER ĐỂ DI TRUYỀN PHỤ THUỘC (DEPENDENCY INJECTION)
// =============================================================================

/// 1. Tạm thời tạo một Mock Repository chạy trên RAM để ứng dụng không bị crash
/// khi bạn chưa xây dựng tầng Data Layer (Lưu file/Database local)
class MockHabitRepository implements HabitRepository {
  @override
  List<Habit> getSuggestedHabits(MoodType mood) => [];

  @override
  Future<void> saveCustomHabit(Habit habit) async {
    // Giả lập độ trễ ghi dữ liệu vào DB local
    await Future.delayed(const Duration(milliseconds: 100));
  }
}

/// 2. Provider cung cấp Repository (Sau này tầng Data hoàn thiện sẽ override lại sau)
final habitRepositoryProvider = Provider<HabitRepository>((ref) {
  return MockHabitRepository();
});

/// 3. Provider cung cấp UseCase lấy danh sách thói quen gợi ý
final getSuggestedHabitsUseCaseProvider = Provider<GetSuggestedHabitsUseCase>((ref) {
  return GetSuggestedHabitsUseCase();
});

/// 4. Provider cung cấp UseCase tạo thói quen tùy chỉnh mới
final addCustomHabitUseCaseProvider = Provider<AddCustomHabitUseCase>((ref) {
  final repository = ref.watch(habitRepositoryProvider);
  return AddCustomHabitUseCase(repository);
});

/// 5. Provider chính quản lý State của toàn bộ màn hình Habit Tracker
final habitScreenProvider = StateNotifierProvider<HabitScreenNotifier, HabitScreenState>((ref) {
  final getSuggestedUseCase = ref.watch(getSuggestedHabitsUseCaseProvider);
  final addCustomUseCase = ref.watch(addCustomHabitUseCaseProvider);

  return HabitScreenNotifier(getSuggestedUseCase, addCustomUseCase);
});