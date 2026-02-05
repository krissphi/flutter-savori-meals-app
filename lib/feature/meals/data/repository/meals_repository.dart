import 'package:savori/core/services/api_service.dart';
import 'package:savori/feature/meals/data/model/meal.dart';

class MealsRepository {
  final ApiService apiService;

  MealsRepository({required this.apiService});

  Future<List<Meal>> getMealsByCategory(String category) async {
    final data = await apiService.fetchMealsByCategory(category);
    return data.map<Meal>((json) => Meal.fromJson(json)).toList();
  }

  Future<Meal> getMealsById(String mealsId) async {
    final data = await apiService.fetchMealsById(mealsId);
    return Meal.fromJson(data[0]);
  }

  Future<Meal> getRandomMeal() async {
    final data = await apiService.fetchRandomMeal();
    return Meal.fromJson(data[0]);
  }

  Future<List<Meal>> getMealsByName(String query) async {
    final data = await apiService.fetchMealsByName(query);
    return data.map<Meal>((json) => Meal.fromJson(json)).toList();
  }
}
