import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/audio_provider.dart';
import '../screens/audio_player_screen.dart';

class MiniAudioPlayer extends ConsumerWidget {
  const MiniAudioPlayer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(audioSessionProvider);
    final currentTrack = session.currentTrack;
    final notifier = ref.read(audioSessionProvider.notifier);

    // Nếu không có bài hát nào được chọn, trả về SizedBox rỗng (ẩn hoàn toàn widget)
    if (currentTrack == null) return const SizedBox.shrink();

    final themeColor = currentTrack.category.accentColor;

    return GestureDetector(
      onTap: () {
        // Khi tap vào thẻ -> Mở lại màn hình AudioPlayerScreen (Màn hình 2)
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AudioPlayerScreen()),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(left: 16, right: 16, bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: currentTrack.category.baseColor, // Đổi màu nền theo mood bài hát
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, -2),
            )
          ],
        ),
        child: Row(
          children: [
            // Icon bài hát
            Text(currentTrack.icon, style: const TextStyle(fontSize: 22)),
            const SizedBox(width: 12),

            // Tên bài hát & Thể loại
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    currentTrack.title,
                    style: TextStyle(fontWeight: FontWeight.bold, color: themeColor, fontSize: 14),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    currentTrack.category.title,
                    style: TextStyle(fontSize: 11, color: themeColor.withValues(alpha: 0.6)),
                  ),
                ],
              ),
            ),

            // Nút Tạm dừng / Tiếp tục kết nối trực tiếp real-time với just_audio
            StreamBuilder<bool>(
              stream: notifier.audioPlayer.playingStream,
              builder: (context, snapshot) {
                final isPlaying = snapshot.data ?? false;
                return IconButton(
                  icon: Icon(
                    isPlaying ? Icons.pause_circle_filled_rounded : Icons.play_circle_filled_rounded,
                    color: themeColor,
                    size: 32,
                  ),
                  onPressed: notifier.togglePlay,
                );
              },
            ),

            IconButton(
              icon: Icon(Icons.skip_next, color: themeColor.withValues(alpha: 0.5), size: 20),
              onPressed: () {
                notifier.nextTrack();
              },
            ),

            // Nút Tắt trình phát nhạc (Xóa bài hát, tắt widget)
            IconButton(
              icon: Icon(Icons.close_rounded, color: themeColor.withValues(alpha: 0.5), size: 20),
              onPressed: () {
                // Gọi hàm clear để tắt nhạc và ẩn Widget ngay lập tức
                notifier.clearCurrentTrack();
              },
            ),
          ],
        ),
      ),
    );
  }
}