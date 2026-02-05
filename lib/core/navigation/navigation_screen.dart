import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:savori/feature/category/ui/categories_screen.dart';
import 'package:savori/feature/favorite/ui/favorite_screen.dart';
import 'package:savori/feature/home/home_screen.dart';
import 'package:savori/feature/meals/data/provider/meals_provider.dart';
import 'package:savori/feature/meals/ui/detail_meals_screen.dart';
import 'package:savori/feature/meals/ui/meals_screen.dart';
import 'package:savori/feature/meals/ui/widget/meals_grid.dart';

class NavigationScreen extends StatefulWidget {
  const NavigationScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _NavigationScreenState();
  }
}

class _NavigationScreenState extends State<NavigationScreen> {
  int _currentScreen = 0;

  void _onItemTapped(int index) {
    setState(() {
      _currentScreen = index;
    });
  }

  void onSearchTapped() {
    showSearch(context: context, delegate: CustomSearchDelegate());
  }

  void goToMeals(BuildContext context, String category) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => MealsScreen(category: category)),
    );
  }

  void goToDetail(BuildContext context, String mealId) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailMealsScreen(mealId: mealId),
      ),
    );
  }

  late List<Widget> pages;

  @override
  void initState() {
    super.initState();
    pages = [
      HomeScreen(
        onDetailPressed: (mealId) => goToDetail(context, mealId),
        onMealsPressed: (category) => goToMeals(context, category),
      ),
      CategoriesScreen(onTap: (category) => goToMeals(context, category)),
      FavoriteScreen(onTap: (mealId) => goToDetail(context, mealId)),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: GestureDetector(
          onTap: onSearchTapped,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                const Icon((Icons.search), color: Colors.grey, size: 20),
                const SizedBox(width: 8),
                Text(
                  'What are we cooking today?',
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.fromLTRB(12.0, 0, 12.0, 0),
        child: pages[_currentScreen],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Category',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorite',
          ),
        ],
        currentIndex: _currentScreen,
        selectedItemColor: Colors.orange,
        onTap: _onItemTapped,
      ),
    );
  }
}

class CustomSearchDelegate extends SearchDelegate {
  void onClearPressed() {
    query = "";
  }

  void onBackPressed(BuildContext context) {
    close(context, null);
  }

  void goToDetail(BuildContext context, String mealId) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailMealsScreen(mealId: mealId),
      ),
    );
  }

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [IconButton(onPressed: onClearPressed, icon: Icon(Icons.clear))];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () => onBackPressed(context),
      icon: Icon(Icons.arrow_back),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return Consumer(
      builder: (context, ref, child) {
        final result = ref.watch(mealsByNameProvider(query));
        final isLandscape =
            MediaQuery.of(context).size.width >
            MediaQuery.of(context).size.height;

        return result.when(
          data: (meals) {
            if (meals.isEmpty) {
              return Center(child: Text("No results found for $query"));
            }

            return Padding(
              padding: const EdgeInsets.all(12.0),
              child: MealsGrid(
                onTap: (mealId) => goToDetail(context, mealId),
                meals: meals,
                count: isLandscape ? 4 : 2,
              ),
            );
          },
          error: (error, stackTrace) => Center(child: Text('Error: $error')),
          loading: () => const Center(child: CircularProgressIndicator()),
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    if (query.isEmpty) {
      return const Center(child: Text("Search Your Favorite Recipe ..."));
    }

    return Consumer(
      builder: (context, ref, child) {
        final result = ref.watch(mealsByNameProvider(query));
        final isLandscape =
            MediaQuery.of(context).size.width >
            MediaQuery.of(context).size.height;

        return result.when(
          data: (meals) {
            if (meals.isEmpty) {
              return Center(child: Text("No results found for $query"));
            }

            return Padding(
              padding: const EdgeInsets.all(12.0),
              child: MealsGrid(
                onTap: (mealId) => goToDetail(context, mealId),
                meals: meals,
                count: isLandscape ? 4 : 2,
              ),
            );
          },
          error: (error, stackTrace) => Center(child: Text('Error: $error')),
          loading: () => const Center(child: CircularProgressIndicator()),
        );
      },
    );
  }
}
