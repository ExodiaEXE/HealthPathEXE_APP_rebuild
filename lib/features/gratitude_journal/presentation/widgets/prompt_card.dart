import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rebuild_healthapp/core/theme/app_colors.dart';
import '../providers/journal_provider.dart';

class PromptCard extends ConsumerWidget {
  const PromptCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formState = ref.watch(journalFormProvider);

    return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.primaryGreen, // Màu vàng pastel mờ ảo như mockup
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
        const Row(
        children: [
        Icon(Icons.auto_awesome, size: 16, color: Colors.white),
     SizedBox(width: 6),
     Text(
    'CÂU HỎI HÔM NAY',
    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 0.5),
    ),
    ],
    ),
    const SizedBox(height: 12),
    Text(
    formState.currentPrompt,
    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white, height: 1.4),
    ),
    const SizedBox(height: 16),
    InkWell(
    onTap: () {
    final newPrompt = ref.read(journalListProvider.notifier).getRandomPrompt();
    ref.read(journalFormProvider.notifier).update(formState.copyWith(currentPrompt: newPrompt));
    },
    child: Row(
    mainAxisSize: MainAxisSize.min,
    children: [
    Icon(Icons.refresh_rounded, size: 16, color: Colors.white.withValues(alpha: 0.8)),
    const SizedBox(width: 4),
    Text(
    'Đổi câu hỏi khác',
    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white.withValues(alpha: 0.8)),
    ),
    ],
    ),
    )
    ],
    ),
    );
  }
}