import 'package:hive_ce/hive_ce.dart';

class HiveService {
  final Box<String> box = Hive.box<String>('favoritesBox');

  Set<String> getFavoriteIds() => box.values.toSet();

  bool isFavorite(String id) => box.containsKey(id);

  Future<void> add(String id) async => box.put(id, id);

  Future<void> remove(String id) async => box.delete(id);
}
