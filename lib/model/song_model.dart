import 'package:hive/hive.dart';

part 'song_model.g.dart';

@HiveType(typeId: 0)
class SongModel {
  @HiveField(0)
  String? id;

  @HiveField(1)
  String? title;

  @HiveField(2)
  String? url;

  @HiveField(3)
  String? localPath;

  SongModel({
    required this.id,
    required this.title,
    required this.url,
    required this.localPath,
  });
}