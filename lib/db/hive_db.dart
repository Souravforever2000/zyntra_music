import 'package:hive_flutter/hive_flutter.dart';
import '../model/song_model.dart';

class HiveDB {
  static const boxName = "songs";

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(SongModelAdapter());
    await Hive.openBox<SongModel>(boxName);
  }

  static Box<SongModel> box() => Hive.box<SongModel>(boxName);
}