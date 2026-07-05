import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rebuild_healthapp/core/theme/app_colors.dart';
import '../providers/habit_provider.dart';

class HabitProgressNavigationBar extends ConsumerWidget {
  const HabitProgressNavigationBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final habitState = ref.watch(habitScreenProvider);

    final totalHabits = habitState.dailyToDos.length;
    final completedHabits = habitState.dailyToDos.where((h) => h.isCompleted).length;
    final progressPercentage = totalHabits > 0 ? (completedHabits / totalHabits) : 0.0;
    final int percentText = (progressPercentage * 100).round();

    final textTheme = Theme.of(context).textTheme;

    // Ẩn hoàn toàn nếu chưa chọn mood hoặc danh sách trống
    if (habitState.selectedMood == null || totalHabits == 0) {
      return const SizedBox.shrink();
    }

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(left: 24.0, right: 24.0, bottom: 12.0),
        child: Container(
          padding: const EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 16,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Tiến độ hôm nay ($percentText%)',
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textDark),
                  ),
                  Text(
                    'Đã xong $completedHabits/$totalHabits',
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.primaryGreen),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: progressPercentage,
                  minHeight: 10,
                  backgroundColor: const Color(0xFFE2F0EC),
                  valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF5CA37B)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}