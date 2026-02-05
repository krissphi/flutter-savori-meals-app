import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:savori/feature/meals/data/provider/meals_provider.dart';
import 'package:savori/feature/meals/ui/detail_meals_screen.dart';
import 'package:savori/feature/meals/ui/widget/meals_grid.dart';

class MealsScreen extends ConsumerWidget {
  const MealsScreen({super.key, required this.category});

  final String category;

  void goToDetail(BuildContext context, String mealId) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailMealsScreen(mealId: mealId),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final meals = ref.watch(mealsByCategoryProvider(category));

    return Scaffold(
      appBar: AppBar(title: Text(category)),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isLandscape = constraints.maxWidth > constraints.maxHeight;

          return meals.when(
            data: (meals) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: MealsGrid(
                  onTap: (mealId) => goToDetail(context, mealId),
                  meals: meals,
                  count: isLandscape ? 4 : 2,
                ),
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stackTrace) => Center(child: Text('Error: $error')),
          );
        },
      ),
    );
  }
}
