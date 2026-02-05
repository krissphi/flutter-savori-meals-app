import 'package:flutter/material.dart';
import 'package:savori/feature/meals/data/model/meal.dart';
import 'package:savori/feature/meals/ui/widget/meal_item.dart';

class MealsGrid extends StatelessWidget {
  const MealsGrid({
    super.key,
    required this.onTap,
    required this.meals,
    this.count = 2,
  });

  final List<Meal> meals;
  final void Function(String) onTap;
  final int count;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      padding: EdgeInsets.symmetric(vertical: 12),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: count,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 3 / 4,
      ),
      itemCount: meals.length,
      itemBuilder: (context, index) {
        final meal = meals[index];
        return InkWell(
          onTap: () => onTap(meal.idMeal),
          child: MealItem(meal: meal),
        );
      },
    );
  }
}
