import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:savori/core/utils/image_error_placeholder.dart';
import 'package:savori/feature/favorite/data/provider/favorite_provider.dart';
import 'package:savori/feature/favorite/util/on_favorite_tapped.dart';
import 'package:savori/feature/meals/data/model/meal.dart';
import 'package:savori/feature/meals/data/provider/meals_provider.dart';
import 'package:savori/feature/meals/ui/widget/actions_detail.dart';
import 'package:savori/feature/meals/ui/widget/ingredients.dart';
import 'package:savori/feature/meals/ui/widget/instructions.dart';
import 'package:savori/feature/meals/ui/widget/labels.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailMealsScreen extends ConsumerWidget {
  const DetailMealsScreen({super.key, required this.mealId});

  final String mealId;

  Future<void> openExternalUrl(String? url) async {
    if (url == null || url.isEmpty) return;
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
    return;
  }

  void toggleFavorite() {}

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final meal = ref.watch(mealDetailProvider(mealId));
    final favorites = ref.watch(favoriteProvider);
    final isFavorite = favorites.contains(mealId);

    final textStyle = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail'),
        actions: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            transitionBuilder: (child, animation) {
              return ScaleTransition(scale: animation, child: child);
            },
            child: IconButton(
              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: Colors.white,
                key: ValueKey<bool>(isFavorite),
              ),
              onPressed: () => onFavoriteTap(context, ref, mealId),
            ),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isLandscape = constraints.maxWidth > constraints.maxHeight;

          return meal.when(
            data: (meal) => isLandscape
                ? landscapeLayout(meal, textStyle)
                : potraitLayout(meal, textStyle),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stackTrace) => Center(child: Text('Error: $error')),
          );
        },
      ),
    );
  }

  Widget landscapeLayout(Meal meal, TextTheme textStyle) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Hero(
                    tag: meal.idMeal,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12.0),
                      child: CachedNetworkImage(
                        height: 256,
                        imageUrl: meal.strMealThumb,
                        fit: BoxFit.cover,
                        errorWidget: (context, url, error) =>
                            const ImageErrorPlaceholder(),
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(12.0, 16.0, 12.0, 4.0),
                      child: Text(
                        meal.strMeal,
                        style: textStyle.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Labels(category: meal.strCategory, area: meal.strArea),
                    ActionsDetail(
                      toYoutube: () => openExternalUrl(meal.strYoutube),
                      toSource: () => openExternalUrl(meal.strSource),
                    ),
                  ],
                ),
              ),
            ],
          ),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: Ingredients(ingredients: meal.ingredients),
              ),
              Expanded(
                flex: 3,
                child: Instructions(instructions: meal.instructions),
              ),
            ],
          ),
          SizedBox(height: 56),
        ],
      ),
    );
  }

  Widget potraitLayout(Meal meal, TextTheme textStyle) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Hero(
            tag: meal.idMeal,
            child: CachedNetworkImage(
              width: double.infinity,
              height: 256,
              imageUrl: meal.strMealThumb,
              fit: BoxFit.cover,
              errorWidget: (context, url, error) =>
                  const ImageErrorPlaceholder(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12.0, 16.0, 12.0, 4.0),
            child: Text(
              meal.strMeal,
              style: textStyle.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Labels(category: meal.strCategory, area: meal.strArea),
          ActionsDetail(
            toYoutube: () => openExternalUrl(meal.strYoutube),
            toSource: () => openExternalUrl(meal.strSource),
          ),
          Ingredients(ingredients: meal.ingredients),
          Instructions(instructions: meal.instructions),
          SizedBox(height: 56),
        ],
      ),
    );
  }
}
