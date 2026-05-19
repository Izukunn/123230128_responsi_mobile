import 'package:hive/hive.dart';

part 'library_game.g.dart'; 

@HiveType(typeId: 1) // ID unik untuk model ini
class LibraryGame extends HiveObject {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String thumbnail;

  @HiveField(3)
  final String genre;

  @HiveField(4)
  final String platform;

  LibraryGame({
    required this.id,
    required this.name,
    required this.thumbnail,
    required this.genre,
    required this.platform,
  });
}