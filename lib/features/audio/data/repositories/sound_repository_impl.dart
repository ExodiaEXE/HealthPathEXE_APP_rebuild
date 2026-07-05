import '../../domain/entities/sound_track.dart';

class SoundRepositoryImpl {
  List<SoundTrack> getAllTracks() {
    return [
      const SoundTrack(id: '1', title: 'Mưa nhẹ trên mái nhà', category: TrackCategory.thuGian, icon: '🌧️', assetPath: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3', durationText: '24 phút'),
      const SoundTrack(id: '2', title: 'Sóng biển đêm', category: TrackCategory.deNgu, icon: '🌙', assetPath: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3', durationText: '45 phút'),
      const SoundTrack(id: '3', title: 'Chim hót buổi sáng', category: TrackCategory.thienNhien, icon: '🐦', assetPath: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-3.mp3', durationText: '18 phút'),
      const SoundTrack(id: '4', title: 'Tần số sóng Alpha tập trung', category: TrackCategory.tapTrung, icon: '⚡', assetPath: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-4.mp3', durationText: '30 phút'),
      const SoundTrack(id: '5', title: 'Tiếng củi cháy tách bách', category: TrackCategory.thienNhien, icon: '🔥', assetPath: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-5.mp3', durationText: '20 phút'),
    ];
  }
}