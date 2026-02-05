import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:savori/feature/category/data/provider/category_provider.dart';
import 'package:savori/feature/home/widget/category_section.dart';
import 'package:savori/feature/home/widget/random_section.dart';
import 'package:savori/feature/meals/data/provider/meals_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({
    super.key,
    required this.onMealsPressed,
    required this.onDetailPressed,
  });

  final void Function(String category) onMealsPressed;
  final void Function(String mealId) onDetailPressed;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final randomMeals = ref.watch(randomMealProvider);
    final categories = ref.watch(homeCategoriesProvider);
    
    return LayoutBuilder(
      builder: (context, constraints) {
        final isLandscape = constraints.maxWidth > constraints.maxHeight;

        if (isLandscape) {
          return SingleChildScrollView(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 1,
                  child: RandomSection(
                    randomMeals: randomMeals,
                    onDetailPressed: onDetailPressed,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  flex: 1,
                  child: CategorySection(
                    categories: categories,
                    onMealsPressed: onMealsPressed,
                  ),
                ),
              ],
            ),
          );
        }
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 12),
              RandomSection(
                randomMeals: randomMeals,
                onDetailPressed: onDetailPressed,
              ),
              SizedBox(height: 12),
              CategorySection(
                categories: categories,
                onMealsPressed: onMealsPressed,
              ),
            ],
          ),
        );
      },
    );
  }
}
