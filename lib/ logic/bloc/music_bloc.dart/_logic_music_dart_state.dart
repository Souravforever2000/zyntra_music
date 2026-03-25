part of '_logic_music_dart_bloc.dart';

@immutable
sealed class LogicMusicDartState {}

final class LogicMusicDartInitial extends LogicMusicDartState {}
class MusicState {
  final SongModel? currentSong;
  final bool isPlaying;

  MusicState({this.currentSong, this.isPlaying = false});

  MusicState copyWith({
    SongModel? currentSong,
    bool? isPlaying,
  }) {
    return MusicState(
      currentSong: currentSong ?? this.currentSong,
      isPlaying: isPlaying ?? this.isPlaying,
    );
  }
}
