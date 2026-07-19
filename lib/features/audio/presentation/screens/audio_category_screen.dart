import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart'; // 🔥 1. BẮT BUỘC: Import GoRouter
import '../../../../routes/app_router.dart'; // 🔥 2. Import AppRoutes từ core router
import '../../domain/entities/sound_track.dart';
import '../providers/audio_provider.dart';

class AudioCategoryScreen extends ConsumerWidget {
  final TrackCategory category;
  const AudioCategoryScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allTracks = ref.watch(audioSessionProvider.select((s) => s.allTracks));
    final categoryTracks = allTracks.where((t) => t.category == category).toList();
    final audioNotifier = ref.read(audioSessionProvider.notifier);

    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(category.title, style: TextStyle(color: category.accentColor, fontWeight: FontWeight.bold)),
        backgroundColor: category.baseColor,
        elevation: 0,
        iconTheme: IconThemeData(color: category.accentColor),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: categoryTracks.length,
        itemBuilder: (context, index) {
          final track = categoryTracks[index];
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            leading: Text(track.icon, style: const TextStyle(fontSize: 28)),
            title: Text(track.title, style: textTheme.bodyLarge),
            subtitle: Text(track.durationText),
            trailing: const Icon(Icons.play_arrow_rounded),
            onTap: () {
              audioNotifier.playTrack(track);
              // 🔥 REFACTOR: Thay Navigator.push bằng context.push đồng bộ tuyến đường tập trung
              context.push(AppRoutes.audioPlayer);
            },
          );
        },
      ),
    );
  }
}