import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:savori/core/services/hive_service.dart';
import 'package:savori/feature/favorite/data/provider/favorite_provider.dart';

class FavoriteNotifier extends Notifier<Set<String>> {
  late HiveService hive;

  @override
  Set<String> build() {
    hive = ref.read(favoriteHiveProvider);
    return hive.getFavoriteIds();
  }

  void toggle(String id) async {
    if (state.contains(id)) {
      await hive.remove(id);
      state = {...state}..remove(id);
    } else {
      await hive.add(id);
      state = {...state, id};
    }
  }
}
