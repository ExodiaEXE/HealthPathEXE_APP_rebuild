import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rebuild_healthapp/core/theme/app_colors.dart';
import '../../domain/entities/journal_entry.dart';
import '../providers/journal_provider.dart';

class InputTypeSelector extends ConsumerWidget {
  const InputTypeSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formState = ref.watch(journalFormProvider);

    final types = [
      _TypeItem(JournalInputType.text, Icons.edit_outlined, 'Viết'),
      _TypeItem(JournalInputType.image, Icons.camera_alt_outlined, 'Ảnh'),
      _TypeItem(JournalInputType.audio, Icons.mic_none_rounded, 'Ghi âm'),
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: types.map((item) {
        final isSelected = formState.selectedType == item.type;
        return Expanded(
          child: GestureDetector(
            onTap: () => ref.read(journalFormProvider.notifier).update(formState.copyWith(selectedType: item.type)),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primaryGreen : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected ? const Color(0xFFEAD4A2) : Colors.grey.withValues(alpha: 0.2),
                  width: 1.2,
                ),
              ),
              child: Column(
                children: [
                  Icon(item.icon, color: isSelected ? AppColors.backgroundLobby : Colors.grey, size: 22),
                  const SizedBox(height: 4),
                  Text(
                    item.label,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                      color: isSelected ? AppColors.primaryDarkGreen : Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _TypeItem {
  final JournalInputType type;
  final IconData icon;
  final String label;
  _TypeItem(this.type, this.icon, this.label);
}