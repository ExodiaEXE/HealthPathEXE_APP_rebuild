import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/habit.dart';
import '../providers/habit_provider.dart';

class HabitItemCard extends ConsumerWidget {
  final Habit habit;

  const HabitItemCard({
    super.key,
    required this.habit,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final habitNotifier = ref.read(habitScreenProvider.notifier);

    final textTheme = Theme.of(context).textTheme;

    return Card(
      elevation: 0,
      color: habit.isCompleted ? AppColors.lightBlue : AppColors.cardBackground,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(
          color: habit.isCompleted ? AppColors.softBlue : AppColors.borderLineLight,
          width: 1.5,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: InkWell(
          onTap: () => habitNotifier.toggleHabit(habit.id),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              children: [
                Icon(
                  habit.isCompleted ? Icons.check_circle : Icons.radio_button_unchecked,
                  color: habit.isCompleted ? AppColors.sageGreen : AppColors.iconUnchecked,
                  size: 28,
                ),
                const SizedBox(width: 16),
                Text(
                  habit.iconEmoji,
                  style: const TextStyle(fontSize: 26),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        habit.title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: habit.isCompleted ? AppColors.primaryGreen : AppColors.textMain,
                          decoration: habit.isCompleted ? TextDecoration.lineThrough : null,
                          decorationColor: AppColors.primaryGreen.withValues(alpha: 0.5),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        habit.duration,
                        style: TextStyle(
                          fontSize: 13,
                          color: habit.isCompleted ? AppColors.textMutedSage : AppColors.textMain,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

}