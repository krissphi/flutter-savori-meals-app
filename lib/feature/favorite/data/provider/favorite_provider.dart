import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:savori/core/services/hive_service.dart';
import 'package:savori/feature/favorite/data/state/favorite_notifier.dart';
import 'package:savori/feature/meals/data/model/meal.dart';
import 'package:savori/feature/meals/data/provider/meals_provider.dart';

final favoriteHiveProvider = Provider<HiveService>((ref) {
  return HiveService();
});

final favoriteProvider = NotifierProvider<FavoriteNotifier, Set<String>>(
  FavoriteNotifier.new,
);

final favoriteMealsProvider = FutureProvider.family<List<Meal>, Set<String>>((
  ref,
  ids,
) async {
  if (ids.isEmpty) return [];

  final repository = ref.read(mealsRepositoryProvider);

  final meals = <Meal>[];
  for (final id in ids) {
    final meal = await repository.getMealsById(id);
    meals.add(meal);
  }

  return meals;
});
