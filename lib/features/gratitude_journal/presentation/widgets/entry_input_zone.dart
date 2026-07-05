import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rebuild_healthapp/core/theme/app_colors.dart';
import '../../domain/entities/journal_entry.dart';
import '../providers/journal_provider.dart';

class EntryInputZone extends ConsumerWidget {
  const EntryInputZone({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formState = ref.watch(journalFormProvider);
    final formNotifier = ref.read(journalFormProvider.notifier);

    return Container(
      width: double.infinity,
      //minHeight: 160,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFDFBF7),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.15)),
      ),
      child: Builder(
        builder: (context) {
          switch (formState.selectedType) {
            // 📝 1. GIAO DIỆN NHẬP VĂN BẢN
            case JournalInputType.text:
              return TextFormField(
                initialValue: formState.text,
                maxLines: null,
                onChanged: (val) => ref
                    .read(journalFormProvider.notifier)
                    .update(formState.copyWith(text: val)),
                decoration: const InputDecoration(
                  hintText:
                      'Nhấp vào đây để chia sẻ điều tốt đẹp nhỏ bé của bạn...',
                  hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                  border: InputBorder.none,
                ),
                style: const TextStyle(
                    fontSize: 15, color: Color(0xFF4A3B20), height: 1.5),
              );

            // 📸 2. GIAO DIỆN TẢI & PREVIEW ẢNH
            case JournalInputType.image:
              if (formState.mediaPath != null) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Stack(
                      alignment: Alignment.topRight,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.file(
                            File(formState.mediaPath!),
                            width: double.infinity,
                            height: 140,
                            fit: BoxFit.cover,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.cancel_rounded,
                              color: Colors.black87, size: 28),
                          onPressed: formNotifier.clearMedia,
                        )
                      ],
                    ),
                    const SizedBox(height: 12),
                    // ✨ THÊM DÒNG NHẬP TIÊU ĐỀ CHO ẢNH
                    TextFormField(
                      key: ValueKey(
                          'image_title_${formState.mediaPath}'), // Tránh lỗi kẹt chữ khi reset form
                      initialValue: formState.title,
                      onChanged: (val) =>
                          formNotifier.update(formState.copyWith(title: val)),
                      decoration: const InputDecoration(
                        hintText: 'Thêm tiêu đề hoặc cảm xúc về bức ảnh này...',
                        hintStyle: TextStyle(color: Colors.grey, fontSize: 13),
                        prefixIcon: Icon(Icons.edit_note_rounded,
                            color: Colors.grey, size: 20),
                        border: UnderlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFFEFECE6))),
                        focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFF6B5328))),
                      ),
                      style: const TextStyle(
                          fontSize: 14, color: Color(0xFF4A3B20)),
                    ),
                  ],
                );
              }
              return InkWell(
                onTap: formNotifier.pickImage,
                borderRadius: BorderRadius.circular(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add_photo_alternate_rounded,
                        size: 44, color: Colors.amber.shade700),
                    const SizedBox(height: 8),
                    const Text('Bấm để tải lên một bức ảnh hôm nay',
                        style: TextStyle(color: Colors.grey, fontSize: 13)),
                  ],
                ),
              );

            // 🎙️ KHU VỰC CẬP NHẬT: TAB GHI ÂM
            case JournalInputType.audio:
              return Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      if (formState.isRecording) {
                        formNotifier.stopRecording();
                      } else {
                        formNotifier.startRecording();
                      }
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: formState.isRecording
                            ? Colors.red.withValues(alpha: 0.15)
                            : Colors.amber.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        formState.isRecording
                            ? Icons.stop_circle_rounded
                            : Icons.mic_none_rounded,
                        size: 42,
                        color: formState.isRecording
                            ? Colors.redAccent
                            : const Color(0xFF6B5328),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    formState.isRecording
                        ? 'Đang lắng nghe tâm sự của bạn... Chạm để Dừng'
                        : (formState.mediaPath != null
                            ? '✨ Đã thu âm xong đoạn thoại biết ơn!'
                            : 'Chạm vào Micro để bắt đầu nói ghi âm'),
                    style: TextStyle(
                        color: formState.isRecording
                            ? Colors.redAccent
                            : Colors.grey.shade600,
                        fontSize: 13),
                  ),

                  // ✨ THÊM DÒNG NHẬP TIÊU ĐỀ CHO ĐOẠN GHI ÂM (Hiển thị khi đã có file ghi âm xong)
                  if (formState.mediaPath != null) ...[
                    const SizedBox(height: 16),
                    TextFormField(
                      key: ValueKey('audio_title_${formState.mediaPath}'),
                      initialValue: formState.title,
                      onChanged: (val) =>
                          formNotifier.update(formState.copyWith(title: val)),
                      decoration: const InputDecoration(
                        hintText:
                            'Đặt tên hoặc ghi chú cho đoạn âm thanh này...',
                        hintStyle: TextStyle(color: Colors.grey, fontSize: 13),
                        prefixIcon: Icon(Icons.audio_file_rounded,
                            color: Colors.grey, size: 20),
                        border: UnderlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFFEFECE6))),
                        focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFF6B5328))),
                      ),
                      style: const TextStyle(
                          fontSize: 14, color: Color(0xFF4A3B20)),
                    ),
                    const SizedBox(height: 4),
                    TextButton(
                      onPressed: formNotifier.clearMedia,
                      child: const Text('Thu âm lại',
                          style:
                              TextStyle(color: Colors.redAccent, fontSize: 12)),
                    )
                  ]
                ],
              );
          }
        },
      ),
    );
  }
}
