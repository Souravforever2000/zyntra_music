import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zyntra_music/services/audio_service.dart';
import 'package:zyntra_music/services/download_service.dart';
import 'package:zyntra_music/ui/all_songs_screen.dart';
import ' logic/bloc/music_bloc.dart/_logic_music_dart_bloc.dart';

import 'db/hive_db.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveDB.init();

  final audioService = AudioService();
  final downloadService = DownloadService();

  runApp(
    BlocProvider(
      create: (_) => MusicBloc(audioService, downloadService),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: AllSongsScreen(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        primaryColor: Colors.red,

        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          elevation: 0,
          centerTitle: true,
        ),

        colorScheme: const ColorScheme.dark(
          primary: Colors.red,
          secondary: Colors.redAccent,
        ),
      ),
    );
  }
}