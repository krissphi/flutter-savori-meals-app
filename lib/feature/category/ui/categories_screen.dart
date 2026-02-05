import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:savori/feature/category/data/model/meals_category.dart';
import 'package:savori/feature/category/data/provider/category_provider.dart';
import 'package:savori/feature/category/ui/widget/categories_grid.dart';

class CategoriesScreen extends ConsumerWidget {
  const CategoriesScreen({super.key, required this.onTap});

  final void Function(String category) onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(categoryProvider);

    return LayoutBuilder(
      builder: (context, constraints) {
        final isLandscape = constraints.maxWidth > constraints.maxHeight;
        return categories.when(
          data: (categories) {
            return CategoriesGrid(
              count: isLandscape ? 4 : 2,
              categories: categories,
              onTap: (MealsCategory category) => onTap(category.strCategory),
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => Center(child: Text('Error: $error')),
        );
      },
    );
  }
}
