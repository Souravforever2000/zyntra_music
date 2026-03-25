import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

import '../db/hive_db.dart';
import '../model/song_model.dart';

class DownloadService {
  final Dio dio = Dio();

  Future<void> downloadSong(SongModel song) async {
    final dir = await getApplicationDocumentsDirectory();
    final path = "${dir.path}/${song.title}.mp3";

    await dio.download(song.url ??"", path);

    print("Downloaded Path: $path");

    final newSong = SongModel(
      id: song.id,
      title: song.title,
      url: song.url,
      localPath: path,
    );

    HiveDB.box().put(song.id, newSong);
  }

  SongModel? getSong(String id) => HiveDB.box().get(id);

  List<SongModel> getAllSongs() => HiveDB.box().values.toList();
}