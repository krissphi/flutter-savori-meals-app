import 'package:flutter/material.dart';
import 'package:savori/feature/category/data/model/meals_category.dart';
import 'package:savori/feature/category/ui/widget/category_item.dart';

class CategoriesGrid extends StatelessWidget {
  const CategoriesGrid({
    super.key,
    required this.categories,
    required this.onTap,
    this.count = 2,
  });
  final int count;
  final List<MealsCategory> categories;
  final void Function(MealsCategory) onTap;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.symmetric(vertical: 12),
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: count,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 3 / 2,
      ),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final category = categories[index];
        return InkWell(
          onTap: () => onTap(category),
          child: CategoryItem(category: category),
        );
      },
    );
  }
}
