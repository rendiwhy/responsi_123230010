import 'package:hive/hive.dart';
part 'fav_spell.g.dart';

@HiveType(typeId: 0)
class FavSpell extends HiveObject {
  @HiveField(0)
  String username;

  @HiveField(1)
  String spell;

  @HiveField(2)
  String use;

  FavSpell({
    required this.username,
    required this.spell,
    required this.use,
  });
}