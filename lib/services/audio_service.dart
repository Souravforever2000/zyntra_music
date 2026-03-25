import 'package:just_audio/just_audio.dart';

class AudioService {
  final AudioPlayer player = AudioPlayer();

  Future<void> play(String path, {bool isLocal = false}) async {
    if (isLocal) {
      await player.setFilePath(path);
    } else {
      await player.setUrl(path);
    }
    player.play();
  }

  void pause() => player.pause();

  Stream<Duration> get positionStream => player.positionStream;
  Stream<Duration?> get durationStream => player.durationStream;

  void seek(Duration position) => player.seek(position);
}