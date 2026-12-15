import 'dart:convert';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../Models/recipe.dart';

class FavouritesProvider extends ChangeNotifier {
  static const _storageKey = 'saved_favourites_v1';

  final List<Recipe> _favourites = [];
  List<Recipe> get favourites => List.unmodifiable(_favourites);

  bool isFavourite(Recipe recipe) =>
      _favourites.any((r) => r.id == recipe.id);

  Future<void> loadFavourites() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) return;

    final decoded = jsonDecode(raw) as List<dynamic>;
    _favourites
      ..clear()
      ..addAll(
        decoded.map((item) {
          final map = item as Map<String, dynamic>;
          return Recipe(
            id: map['id'] as int,
            name: (map['name'] as String?) ?? 'Saved Recipe',
            imageUrl: (map['imageUrl'] as String?) ?? '',
            category: (map['category'] as String?) ?? 'Saved',
            area: (map['area'] as String?) ?? 'Offline',
            calories: (map['calories'] as int?) ?? 380,
            ingredients: (map['ingredients'] as List<dynamic>?)
                    ?.map((e) => e.toString())
                    .toList() ??
                const ['Saved offline'],
            instructions: (map['instructions'] as String?) ??
                'Saved for offline viewing.',
          );
        }),
      );
    notifyListeners();
  }

  Future<void> toggleFavourite(Recipe recipe) async {
    if (isFavourite(recipe)) {
      _favourites.removeWhere((r) => r.id == recipe.id);
    } else {
      _favourites.add(recipe);
    }
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(
      _favourites
          .map((r) => {
                'id': r.id,
                'name': r.name,
                'imageUrl': r.imageUrl,
                'category': r.category,
                'area': r.area,
                'calories': r.calories,
                'ingredients': r.ingredients,
                'instructions': r.instructions,
              })
          .toList(),
    );
    await prefs.setString(_storageKey, encoded);
  }
}
