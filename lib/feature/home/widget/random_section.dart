import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:savori/feature/meals/data/model/meal.dart';
import 'package:savori/feature/meals/ui/widget/random_meal_item.dart';

class RandomSection extends StatelessWidget {
  const RandomSection({
    super.key,
    required this.randomMeals,
    required this.onDetailPressed,
  });

  final AsyncValue<Meal> randomMeals;
  final void Function(String mealId) onDetailPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Meal of The Day",
          style: Theme.of(
            context,
          ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 12),
        randomMeals.when(
          data: (meal) {
            return RandomMealItem(
              meal: meal,
              onPressed: () => onDetailPressed(meal.idMeal),
            );
          },
          loading: () => Container(
            width: double.infinity,
            height: 200,
            color: Colors.grey[300],
            child: const Center(child: CircularProgressIndicator()),
          ),
          error: (error, stackTrace) => Container(
            width: double.infinity,
            height: 200,
            color: Colors.grey[300],
            child: Center(child: Text('Error: $error')),
          ),
        ),
      ],
    );
  }
}
