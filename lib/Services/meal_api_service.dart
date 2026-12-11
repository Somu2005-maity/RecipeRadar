import 'dart:convert';
import 'package:http/http.dart' as http;
import '../Models/recipe.dart';

class MealApiService {
  static const _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  /// Fetches recipes from TheMealDB API by search query.
  static Future<List<Recipe>> fetchRecipes([String query = '']) async {
    final uri = Uri.parse('$_baseUrl/search.php?s=${Uri.encodeComponent(query)}');
    final response = await http.get(uri).timeout(const Duration(seconds: 10));

    if (response.statusCode != 200) {
      throw Exception('Failed to load recipes (${response.statusCode})');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final meals = data['meals'] as List<dynamic>?;
    if (meals == null) return [];

    return meals.map((json) => _fromMealJson(json as Map<String, dynamic>)).toList();
  }

  static Recipe _fromMealJson(Map<String, dynamic> json) {
    final ingredients = <String>[];
    for (var i = 1; i <= 20; i++) {
      final ing = (json['strIngredient$i'] as String?)?.trim() ?? '';
      final measure = (json['strMeasure$i'] as String?)?.trim() ?? '';
      if (ing.isNotEmpty) {
        ingredients.add(measure.isNotEmpty ? '$measure $ing' : ing);
      }
    }

    return Recipe(
      id: int.tryParse(json['idMeal']?.toString() ?? '') ??
          json['strMeal'].hashCode,
      name: (json['strMeal'] as String?) ?? 'Unknown Recipe',
      category: (json['strCategory'] as String?) ?? 'General',
      area: (json['strArea'] as String?) ?? 'International',
      imageUrl: (json['strMealThumb'] as String?) ?? '',
      ingredients: ingredients,
      instructions: (json['strInstructions'] as String?) ?? '',
    );
  }
}
