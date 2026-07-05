import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import '../../data/repositories/sound_repository_impl.dart';
import '../../domain/entities/sound_track.dart';

class AudioSessionState {
  final List<SoundTrack> allTracks;
  final List<SoundTrack> recentTracks;
  final SoundTrack? currentTrack;

  AudioSessionState({
    required this.allTracks,
    this.recentTracks = const [],
    this.currentTrack,
  });

  AudioSessionState copyWith({
    List<SoundTrack>? allTracks,
    List<SoundTrack>? recentTracks,
    SoundTrack? currentTrack,
  }) {
    return AudioSessionState(
      allTracks: allTracks ?? this.allTracks,
      recentTracks: recentTracks ?? this.recentTracks,
      currentTrack: currentTrack ?? this.currentTrack,
    );
  }
}

class AudioSessionNotifier extends StateNotifier<AudioSessionState> {
  final AudioPlayer audioPlayer = AudioPlayer();
  final _repo = SoundRepositoryImpl();

  AudioSessionNotifier() : super(AudioSessionState(allTracks: [])) {
    state = state.copyWith(allTracks: _repo.getAllTracks());
  }

  void playTrack(SoundTrack track) async {
    state = state.copyWith(currentTrack: track);

    // Thêm vào danh sách nghe gần đây mà không trùng lặp
    final updatedRecents = List<SoundTrack>.from(state.recentTracks)
      ..removeWhere((t) => t.id == track.id)
      ..insert(0, track);
    state = state.copyWith(recentTracks: updatedRecents.take(5).toList());

    try {
      await audioPlayer.setUrl(track.assetPath);
      audioPlayer.play();
    } catch (e) {
      debugPrint("Lỗi tải âm thanh: $e");
    }
  }

  void togglePlay() {
    if (audioPlayer.playing) {
      audioPlayer.pause();
    } else {
      audioPlayer.play();
    }
  }

  void nextTrack() {
    if (state.currentTrack == null) return;
    final currentIndex = state.allTracks.indexWhere((t) => t.id == state.currentTrack!.id);
    if (currentIndex != -1 && currentIndex < state.allTracks.length - 1) {
      playTrack(state.allTracks[currentIndex + 1]);
    }
  }

  void prevTrack() {
    if (state.currentTrack == null) return;
    final currentIndex = state.allTracks.indexWhere((t) => t.id == state.currentTrack!.id);
    if (currentIndex > 0) {
      playTrack(state.allTracks[currentIndex - 1]);
    }
  }


  void clearCurrentTrack() {
    audioPlayer.stop(); // Dừng phát nhạc hoàn toàn
    state = state.copyWith(currentTrack: null); // Xóa bài hát đang chọn về null -> Tự động ẩn Widget
  }

  @override
  void dispose() {
    audioPlayer.dispose();
    super.dispose();
  }
}

final audioSessionProvider = StateNotifierProvider<AudioSessionNotifier, AudioSessionState>((ref) {
  return AudioSessionNotifier();
});