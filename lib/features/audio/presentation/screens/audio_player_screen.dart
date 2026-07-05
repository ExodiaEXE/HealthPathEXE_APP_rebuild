import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:rxdart/rxdart.dart'; // <--- 1. TÍCH HỢP THƯ VIỆN RXDART CHÍNH THỨC
import '../providers/audio_provider.dart';
import '../widgets/breathing_wave_circle.dart';

class AudioPlayerScreen extends ConsumerWidget {
  const AudioPlayerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(audioSessionProvider);
    final currentTrack = session.currentTrack;
    final notifier = ref.read(audioSessionProvider.notifier);

    if (currentTrack == null) {
      return const Scaffold(
        body: Center(child: Text("Không có bài hát nào")),
      );
    }

    final themeColor = currentTrack.category.accentColor;

    return Scaffold(
      // Thay đổi màu nền toàn màn hình theo Mood của bài đang chọn giống mockup 2
      //backgroundColor: currentTrack.category.baseColor.withValues(alpha: 0.5),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.keyboard_arrow_down, color: themeColor, size: 32),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          currentTrack.category.title.toUpperCase(),
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: themeColor,
            letterSpacing: 2,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            // VÒNG TRÒN SÓNG THỞ ĐỘC LẬP TỰ ĐỘNG LOOP
            BreathingWaveCircle(themeColor: themeColor),
            const Spacer(),

            // THÔNG TIN BÀI HÁT
            Text(
              currentTrack.title,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: themeColor),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(
              currentTrack.category.title,
              style: TextStyle(fontSize: 14, color: themeColor.withValues(alpha: 0.6)),
            ),
            const SizedBox(height: 40),

            // PROGRESS BAR NỐI TRỰC TIẾP STREAM SỬ DỤNG RXDART
            StreamBuilder<PositionData>(
              // 2. Sử dụng Rx.combineLatest2 chuẩn từ thư viện rxdart
              stream: Rx.combineLatest2<Duration, Duration?, PositionData>(
                notifier.audioPlayer.positionStream,
                notifier.audioPlayer.durationStream,
                    (position, duration) => PositionData(position, duration ?? Duration.zero),
              ),
              builder: (context, snapshot) {
                final positionData = snapshot.data ?? PositionData(Duration.zero, Duration.zero);
                return Column(
                  children: [
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        activeTrackColor: themeColor,
                        inactiveTrackColor: themeColor.withValues(alpha: 0.15),
                        thumbColor: themeColor,
                        trackHeight: 4,
                        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                      ),
                      child: Slider(
                        min: 0,
                        max: positionData.duration.inMilliseconds.toDouble(),
                        value: positionData.position.inMilliseconds.toDouble().clamp(
                          0.0,
                          positionData.duration.inMilliseconds.toDouble(),
                        ),
                        onChanged: (value) => notifier.audioPlayer.seek(
                          Duration(milliseconds: value.toInt()),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _formatDuration(positionData.position),
                            style: TextStyle(fontSize: 12, color: themeColor.withValues(alpha: 0.6)),
                          ),
                          Text(
                            _formatDuration(positionData.duration),
                            style: TextStyle(fontSize: 12, color: themeColor.withValues(alpha: 0.6)),
                          ),
                        ],
                      ),
                    )
                  ],
                );
              },
            ),
            const SizedBox(height: 24),

            // ĐIỀU KHIỂN PHÁT NHẠC
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  icon: Icon(Icons.skip_previous_rounded, size: 36, color: themeColor),
                  onPressed: notifier.prevTrack,
                ),
                StreamBuilder<bool>(
                  stream: notifier.audioPlayer.playingStream,
                  builder: (context, snapshot) {
                    final isPlaying = snapshot.data ?? false;
                    return IconButton(
                      icon: Icon(
                        isPlaying ? Icons.pause_circle_filled_rounded : Icons.play_circle_filled_rounded,
                        size: 72,
                        color: themeColor,
                      ),
                      onPressed: notifier.togglePlay,
                    );
                  },
                ),
                IconButton(
                  icon: Icon(Icons.skip_next_rounded, size: 36, color: themeColor),
                  onPressed: notifier.nextTrack,
                ),
              ],
            ),

            // THANH VOLUME
            const SizedBox(height: 20),
            Row(
              children: [
                Icon(Icons.volume_down_rounded, size: 20, color: themeColor.withValues(alpha: 0.6)),
                Expanded(
                  child: StreamBuilder<double>(
                    stream: notifier.audioPlayer.volumeStream,
                    builder: (context, snapshot) {
                      final volume = snapshot.data ?? 1.0;
                      return Slider(
                        activeColor: themeColor.withValues(alpha: 0.7),
                        inactiveColor: themeColor.withValues(alpha: 0.1),
                        value: volume,
                        onChanged: (v) => notifier.audioPlayer.setVolume(v),
                      );
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  String _formatDuration(Duration d) {
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}

// Lớp bổ trợ gộp luồng dữ liệu thời gian phát
class PositionData {
  final Duration position;
  final Duration duration;
  PositionData(this.position, this.duration);
}