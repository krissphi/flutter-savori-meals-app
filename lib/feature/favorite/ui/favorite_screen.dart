import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:savori/feature/favorite/data/provider/favorite_provider.dart';
import 'package:savori/feature/meals/ui/widget/meals_grid.dart';

class FavoriteScreen extends ConsumerWidget {
  const FavoriteScreen({super.key, required this.onTap});

  final void Function(String mealId) onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoriteIds = ref.watch(favoriteProvider);

    if (favoriteIds.isEmpty) {
      return const Center(child: Text('Add some favorite meals!'));
    }

    final favoriteMeals = ref.watch(favoriteMealsProvider(favoriteIds));

    return LayoutBuilder(
      builder: (context, constraints) {
        final isLandscape = constraints.maxWidth > constraints.maxHeight;
        return favoriteMeals.when(
          data: (favorite) {
            return MealsGrid(
              onTap: (mealId) => onTap(mealId),
              meals: favorite,
              count: isLandscape ? 4 : 2,
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => Center(child: Text('Error: $error')),
        );
      },
    );
  }
}
