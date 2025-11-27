import 'package:hive/hive.dart';

part 'favorite_entity.g.dart';

@HiveType(typeId: 0)
class FavoriteEntity {
  @HiveField(0)
  final String imageUrl;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final String price;

  FavoriteEntity({
    required this.imageUrl,
    required this.name,
    required this.description,
    required this.price,
  });
}
