class Meal {
  final String idMeal;
  final String strMeal;
  final String? strMealAlternate;
  final String strCategory;
  final String strArea;
  final List<String> instructions;
  final String strMealThumb;
  final String? strTags;
  final String strYoutube;
  final String? strSource;
  final List<Ingredient> ingredients;

  Meal({
    required this.idMeal,
    required this.strMeal,
    this.strMealAlternate,
    required this.strCategory,
    required this.strArea,
    required this.instructions,
    required this.strMealThumb,
    this.strTags,
    required this.strYoutube,
    this.strSource,
    required this.ingredients,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    List<Ingredient> tempIngredients = [];
    for (int i = 1; i <= 20; i++) {
      final ingredient = json['strIngredient$i'];
      final measure = json['strMeasure$i'];

      if (ingredient != null && ingredient.toString().trim().isNotEmpty) {
        tempIngredients.add(
          Ingredient(
            name: ingredient.toString().trim(),
            measure: measure?.toString().trim() ?? "",
          ),
        );
      }
    }

    List<String> parseInstructions(String instructions) {
      return instructions
          .split('.')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .map((e) => '$e.')
          .toList();
    }

    return Meal(
      idMeal: json['idMeal'] ?? "",
      strMeal: json['strMeal'] ?? "",
      strMealAlternate: json['strMealAlternate'],
      strCategory: json['strCategory'] ?? "",
      strArea: json['strArea'] ?? "",
      instructions: parseInstructions(json['strInstructions'] ?? ""),
      strMealThumb: json['strMealThumb'] ?? "",
      strTags: json['strTags'],
      strYoutube: json['strYoutube'] ?? "",
      strSource: json['strSource'],
      ingredients: tempIngredients,
    );
  }
}

class Ingredient {
  final String name;
  final String measure;

  Ingredient({required this.name, required this.measure});
}
