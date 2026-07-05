import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart'; // 1. BẮT BUỘC: Import thư viện điều hướng mới
import 'package:rebuild_healthapp/features/audio/domain/entities/sound_track.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../routes/app_router.dart'; // 2. Import hằng số AppRoutes
import '../providers/audio_provider.dart';
import '../widgets/mini_audio_player.dart';
import '../widgets/mood_quick_play_card.dart';

class SoundLobbyScreen extends ConsumerWidget {
  const SoundLobbyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recentTracks = ref.watch(audioSessionProvider.select((s) => s.recentTracks));
    final audioNotifier = ref.read(audioSessionProvider.notifier);

    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.backgroundLobby,
      // ✨ TIỆN ÍCH THÊM: Tạo một nút AppBar nhỏ dẫn sang màn hình Profile để bạn test luồng Router mới mượt mà
      body: SafeArea(
        child: ListView(
          //padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
          padding: const EdgeInsets.all(24.0),
          children: [
            Text('Trạm âm thanh', style: textTheme.labelMedium),
            const SizedBox(height: 4),
            Text('Hôm nay bạn muốn nghe gì?', style: textTheme.headlineLarge),
            const SizedBox(height: 24),

            Text('GỢI Ý THEO TRẠNG THÁI', style: textTheme.titleSmall),
            const SizedBox(height: 16),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 1.15,
              children: TrackCategory.values.map((category) => MoodQuickPlayCard(
                category: category,
                // 🔥 REFACTOR: Chuyển hướng sạch qua đường dẫn định danh, truyền kèm object thông qua tham số `extra`
                onTap: () => context.push(AppRoutes.audioCategory, extra: category),
              )).toList(),
            ),

            const SizedBox(height: 32),
            Text('NGHE GẦN ĐÂY', style: textTheme.titleSmall),
            const SizedBox(height: 12),

            if (recentTracks.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Center(child: Text('Chưa có dữ liệu phát gần đây', style: textTheme.bodySmall)),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: recentTracks.length,
                itemBuilder: (context, index) {
                  final track = recentTracks[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    elevation: 0,
                    color: AppColors.cardBackground,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    child: ListTile(
                      onTap: () {
                        audioNotifier.playTrack(track);
                        // 🔥 REFACTOR: Gọi Router mở trình chơi nhạc tập trung
                        context.push(AppRoutes.audioPlayer);
                      },
                      leading: Text(track.icon, style: const TextStyle(fontSize: 24)),
                      title: Text(track.title, style: textTheme.bodyLarge),
                      subtitle: Text('${track.category.title} · ${track.durationText}', style: textTheme.bodySmall),
                      trailing: const Icon(Icons.play_circle_fill, size: 36, color: AppColors.deepGreen),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
      bottomNavigationBar: const SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [MiniAudioPlayer()],
        ),
      ),
    );
  }
}