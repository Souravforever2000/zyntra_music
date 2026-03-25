import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../model/song_model.dart';
import '../../../services/audio_service.dart';
import '../../../services/download_service.dart';
import '_logic_music_dart_event.dart';


part '_logic_music_dart_state.dart';

class MusicBloc extends Bloc<MusicEvent, MusicState> {
  final AudioService audioService;
  final DownloadService downloadService;

  MusicBloc(this.audioService, this.downloadService)
      : super(MusicState()) {
    on<PlaySongEvent>(_play);
    on<PauseSongEvent>(_pause);
    on<DownloadSongEvent>(_download);
  }

  void _play(PlaySongEvent event, Emitter<MusicState> emit) async {
    final local = downloadService.getSong(event.song.id ?? "");

    if (local != null) {
      await audioService.play(local.localPath ?? "", isLocal: true);
    } else {
      await audioService.play(event.song.url ?? "");
    }

    emit(state.copyWith(currentSong: event.song, isPlaying: true));
  }

  void _pause(PauseSongEvent event, Emitter<MusicState> emit) {
    audioService.pause();
    emit(state.copyWith(isPlaying: false));
  }

  void _download(
      DownloadSongEvent event, Emitter<MusicState> emit) async {
    await downloadService.downloadSong(event.song);
  }
}
