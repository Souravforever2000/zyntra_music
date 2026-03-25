import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../ logic/bloc/music_bloc.dart/_logic_music_dart_bloc.dart';
import '../ logic/bloc/music_bloc.dart/_logic_music_dart_event.dart';

import '../model/song_model.dart';
import '../services/download_service.dart';

class DownloadedScreen extends StatefulWidget {
  const DownloadedScreen({super.key});

  @override
  State<DownloadedScreen> createState() => _DownloadedScreenState();
}

class _DownloadedScreenState extends State<DownloadedScreen> {
  final downloadService = DownloadService();
  List<SongModel> songs = [];

  @override
  void initState() {
    super.initState();
    songs = downloadService.getAllSongs();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Offline 🔥")),

      body: songs.isEmpty
          ? const Center(
        child: Text(
          "No Downloads Yet",
          style: TextStyle(color: Colors.grey),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: songs.length,
        itemBuilder: (context, i) {
          final song = songs[i];

          return GestureDetector(
            onTap: () {
              context.read<MusicBloc>().add(PlaySongEvent(song));
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Icon(Icons.download, color: Colors.red),
                  const SizedBox(width: 10),
                  Text(
                    song.title ??"",
                    style: const TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}