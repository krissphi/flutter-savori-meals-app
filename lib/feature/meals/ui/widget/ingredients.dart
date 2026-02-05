import 'package:flutter/material.dart';
import 'package:savori/feature/meals/data/model/meal.dart';

class Ingredients extends StatelessWidget {
  const Ingredients({super.key, required this.ingredients});

  final List<Ingredient> ingredients;

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Icon(Icons.shopping_basket, color: Colors.orangeAccent),
              const SizedBox(width: 8),
              Text(
                "Ingredients",
                style: textStyle.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.white,
            ),

            child: Column(
              children: List.generate(ingredients.length, (index) {
                final ingredient = ingredients[index];
                return Column(
                  children: [
                    ListTile(
                      dense: true,
                      title: Text(
                        ingredient.name,
                        style: textStyle.bodyMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      trailing: Text(
                        ingredient.measure,
                        style: textStyle.bodyMedium,
                      ),
                    ),
                    Divider(height: 1, color: Colors.grey[200]),
                  ],
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
