import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../ logic/bloc/music_bloc.dart/_logic_music_dart_bloc.dart';
import '../ logic/bloc/music_bloc.dart/_logic_music_dart_event.dart';

import '../model/song_model.dart';
import 'downloaded_screen.dart';

class AllSongsScreen extends StatelessWidget {
  AllSongsScreen({super.key});

  final songs = [
    SongModel(
      id: "1",
      title: "Night Drive",
      url: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3",
      localPath: "",
    ),
    SongModel(
      id: "2",
      title: "Red Vibes",
      url: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3",
      localPath: "",
    ),
    SongModel(
      id: "1",
      title: "Night Drive",
      url: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3",
      localPath: "",
    ),
    SongModel(
      id: "2",
      title: "Red Vibes",
      url: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3",
      localPath: "",
    ),
    SongModel(
      id: "1",
      title: "Night Drive",
      url: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3",
      localPath: "",
    ),
    SongModel(
      id: "2",
      title: "Red Vibes",
      url: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3",
      localPath: "",
    ),
    SongModel(
      id: "1",
      title: "Night Drive",
      url: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3",
      localPath: "",
    ),
    SongModel(
      id: "2",
      title: "Red Vibes",
      url: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3",
      localPath: "",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Zyntra 🎧"),
        actions: [
          IconButton(
            icon: const Icon(Icons.download, color: Colors.red),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => BlocProvider.value(
                    value: context.read<MusicBloc>(),
                    child: const DownloadedScreen(),
                  ),
                ),
              );
            },
          )
        ],
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: songs.length,
        itemBuilder: (context, i) {
          final song = songs[i];

          return GestureDetector(
            onTap: () {
              context.read<MusicBloc>().add(PlaySongEvent(song));
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.red.withOpacity(0.3)),
              ),
              child: Row(
                children: [

                  /// 🎵 ICON
                  Container(
                    height: 60,
                    width: 60,
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Icon(Icons.music_note,
                        color: Colors.red, size: 30),
                  ),

                  const SizedBox(width: 15),

                  /// 🎶 TITLE
                  Expanded(
                    child: Text(
                      song.title ?? "",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  /// ⬇️ DOWNLOAD
                  IconButton(
                    icon: const Icon(Icons.download, color: Colors.red),
                    onPressed: () {
                      context
                          .read<MusicBloc>()
                          .add(DownloadSongEvent(song));

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          backgroundColor: Colors.black,
                          content: Text(
                            "${song.title} Downloading...",
                            style: const TextStyle(color: Colors.red),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),

      /// 🎧 MINI PLAYER
      bottomNavigationBar: BlocBuilder<MusicBloc, MusicState>(
        builder: (context, state) {
          if (state.currentSong == null) return const SizedBox();

          return Container(
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey[900],
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.red),
            ),
            child: Row(
              children: [

                const Icon(Icons.music_note, color: Colors.red),

                const SizedBox(width: 10),

                Expanded(
                  child: Text(
                    state.currentSong!.title ??"",
                    style: const TextStyle(color: Colors.white),
                  ),
                ),

                IconButton(
                  icon: Icon(
                    state.isPlaying
                        ? Icons.pause
                        : Icons.play_arrow,
                    color: Colors.red,
                  ),
                  onPressed: () {
                    if (state.isPlaying) {
                      context.read<MusicBloc>().add(PauseSongEvent());
                    } else {
                      context
                          .read<MusicBloc>()
                          .add(PlaySongEvent(state.currentSong!));
                    }
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}