import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:savori/feature/category/data/model/meals_category.dart';
import 'package:savori/feature/category/ui/widget/categories_grid.dart';

class CategorySection extends StatelessWidget {
  const CategorySection({
    super.key,
    required this.categories,
    required this.onMealsPressed,
  });

  final AsyncValue<List<MealsCategory>> categories;
  final void Function(String category) onMealsPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Top Categories",
          style: Theme.of(
            context,
          ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
        ),
        categories.when(
          data: (categories) {
            return CategoriesGrid(
              categories: categories,
              onTap: (MealsCategory category) =>
                  onMealsPressed(category.strCategory),
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => Center(child: Text('Error: $error')),
        ),
      ],
    );
  }
}
