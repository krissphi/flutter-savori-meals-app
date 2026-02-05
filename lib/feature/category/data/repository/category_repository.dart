import 'package:savori/feature/category/data/model/meals_category.dart';
import 'package:savori/core/services/api_service.dart';

class CategoryRepository {
  final ApiService apiService;

  CategoryRepository({required this.apiService});

  Future<List<MealsCategory>> getCategories() async {
    final data = await apiService.fetchCategory();
    return data
        .map<MealsCategory>((json) => MealsCategory.fromJson(json))
        .toList();
  }
}
