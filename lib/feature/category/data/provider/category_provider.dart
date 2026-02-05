import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:savori/core/services/api_service.dart';
import 'package:savori/feature/category/data/model/meals_category.dart';
import 'package:savori/feature/category/data/repository/category_repository.dart';

final categoryApiProvider = Provider((ref) => ApiService());

final categoryRepositoryProvider = Provider(
  (ref) => CategoryRepository(apiService: ref.read(categoryApiProvider)),
);

final categoryProvider = FutureProvider<List<MealsCategory>>((ref) async {
  final repository = ref.read(categoryRepositoryProvider);
  final categories = await repository.getCategories();
  return categories;
});

final homeCategoriesProvider = Provider<AsyncValue<List<MealsCategory>>>((ref) {
  final categoriesAsync = ref.watch(categoryProvider);

  return categoriesAsync.whenData((categories) {
    return categories.take(4).toList();
  });
});
