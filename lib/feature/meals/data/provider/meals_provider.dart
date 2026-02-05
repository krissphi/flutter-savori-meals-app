import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:savori/core/services/api_service.dart';
import 'package:savori/feature/meals/data/repository/meals_repository.dart';

final mealsApiProvider = Provider((ref) => ApiService());

final mealsRepositoryProvider = Provider(
  (ref) => MealsRepository(apiService: ref.read(mealsApiProvider)),
);

final mealsByCategoryProvider = FutureProvider.family((
  ref,
  String category,
) async {
  final repository = ref.read(mealsRepositoryProvider);
  final meals = await repository.getMealsByCategory(category);
  return meals;
});

final mealDetailProvider = FutureProvider.family((
  ref,
  String mealsId,
) async {
  final repository = ref.read(mealsRepositoryProvider);
  final meal = await repository.getMealsById(mealsId);
  return meal;
});

final randomMealProvider = FutureProvider((ref) async {
  final repository = ref.read(mealsRepositoryProvider);
  final meal = await repository.getRandomMeal();
  return meal;
});

final mealsByNameProvider = FutureProvider.family.autoDispose((
  ref,
  String query,
) async {
  final repository = ref.read(mealsRepositoryProvider);
  final meals = await repository.getMealsByName(query);
  return meals;
});
