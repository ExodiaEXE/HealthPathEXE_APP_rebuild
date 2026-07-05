import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/mood_style_config.dart';
import '../../domain/entities/habit.dart';
import '../providers/habit_provider.dart';

class MoodSelectorWidget extends ConsumerWidget {
  const MoodSelectorWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedMood = ref.watch(habitScreenProvider.select((state) => state.selectedMood));
    final habitNotifier = ref.read(habitScreenProvider.notifier);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildMoodButton(context, MoodType.tired, selectedMood, habitNotifier),
        _buildMoodButton(context, MoodType.ok, selectedMood, habitNotifier),
        _buildMoodButton(context, MoodType.excited, selectedMood, habitNotifier),
      ],
    );
  }

  Widget _buildMoodButton(
      BuildContext context,
      MoodType mood,
      MoodType? currentMood,
      HabitScreenNotifier notifier,
      ) {
    final isSelected = currentMood == mood;
    final config = MoodStyleConfig.fromMood(mood);

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6.0),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          height: 100,
          decoration: BoxDecoration(
            color: isSelected ? config.activeBackground : config.baseBackground,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: isSelected ? config.activeBorder : config.activeBorder.withValues(alpha: 0.2),
              width: isSelected ? 2.0 : 1.0,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: InkWell(
              onTap: () => notifier.selectMood(mood),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(config.emoji, style: const TextStyle(fontSize: 28)),
                  const SizedBox(height: 8),
                  Text(
                    config.title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                      color: config.textColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}