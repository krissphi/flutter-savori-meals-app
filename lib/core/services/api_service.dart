import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = "https://themealdb.com/api/json/v1/1";

  Future<List<dynamic>> fetchCategory() async {
    final res = await http.get(Uri.parse('$baseUrl/categories.php'));
    if (res.statusCode != 200) {
      throw Exception('Failed to load categories');
    }
    final data = jsonDecode(res.body)['categories'];
    return data ?? [];
  }

  Future<List<dynamic>> fetchMealsByCategory(String category) async {
    final res = await http.get(Uri.parse('$baseUrl/filter.php?c=$category'));
    if (res.statusCode != 200) {
      throw Exception('Failed to load meals for category $category');
    }
    final data = jsonDecode(res.body)['meals'];
    return data ?? [];
  }

  Future<dynamic> fetchMealsById(String mealsId) async {
    final res = await http.get(Uri.parse("$baseUrl/lookup.php?i=$mealsId"));
    if (res.statusCode != 200) {
      throw Exception('Failed to load meal with id $mealsId');
    }
    final data = jsonDecode(res.body)['meals'];
    return data ?? [];
  }

  Future<dynamic> fetchRandomMeal() async {
    final res = await http.get(Uri.parse("$baseUrl/random.php"));
    if (res.statusCode != 200) {
      throw Exception('Failed to load random meal');
    }

    final data = jsonDecode(res.body)['meals'];
    return data ?? [];
  }

  Future<List<dynamic>> fetchMealsByName(String query) async {
    final res = await http.get(Uri.parse("$baseUrl/search.php?s=$query"));
    if (res.statusCode != 200) {
      throw Exception('Failed to load meals for search query $query');
    }

    final data = jsonDecode(res.body)['meals'];

    return data ?? [];
  }
}
