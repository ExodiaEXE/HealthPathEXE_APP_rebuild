import '../entities/sound_track.dart';

abstract class SoundRepository {
  List<SoundTrack> getHealingSounds();
}