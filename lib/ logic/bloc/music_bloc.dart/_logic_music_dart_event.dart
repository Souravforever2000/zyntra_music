import '../../../model/song_model.dart';

abstract class MusicEvent {}

class PlaySongEvent extends MusicEvent {
  final SongModel song;
  PlaySongEvent(this.song);
}

class PauseSongEvent extends MusicEvent {}

class DownloadSongEvent extends MusicEvent {
  final SongModel song;
  DownloadSongEvent(this.song);
}
