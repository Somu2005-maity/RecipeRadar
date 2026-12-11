import 'package:material_ui/material_ui.dart';
import '../Data/recipes.dart';
import '../Models/recipe.dart';
import '../Services/meal_api_service.dart';

class LoginRecord {
  final String email;
  final DateTime timestamp;

  const LoginRecord({required this.email, required this.timestamp});
}

class RecipeViewRecord {
  final Recipe recipe;
  final DateTime timestamp;

  const RecipeViewRecord({required this.recipe, required this.timestamp});
}

class AppState extends ChangeNotifier {
  AppState._();
  static final AppState instance = AppState._();

  final List<Recipe> _customRecipes = [];
  final List<Recipe> _apiRecipes = [];
  final List<LoginRecord> _loginHistory = [];
  final List<RecipeViewRecord> _viewHistory = [];
  bool isLoadingApi = false;
  String? apiError;

  List<Recipe> get allRecipes => [
        ..._customRecipes,
        ...(_apiRecipes.isNotEmpty ? _apiRecipes : recipes),
      ];
  List<Recipe> get addedRecipes => List.unmodifiable(_customRecipes);
  List<LoginRecord> get loginHistory => List.unmodifiable(_loginHistory);
  List<RecipeViewRecord> get viewHistory => List.unmodifiable(_viewHistory);

  void recordLogin(String email) {
    _loginHistory.insert(
      0,
      LoginRecord(email: email, timestamp: DateTime.now()),
    );
    notifyListeners();
  }

  void recordRecipeView(Recipe recipe) {
    _viewHistory.removeWhere((item) => item.recipe.id == recipe.id);
    _viewHistory.insert(
      0,
      RecipeViewRecord(recipe: recipe, timestamp: DateTime.now()),
    );
    notifyListeners();
  }

  Future<void> fetchLiveRecipes([String query = '']) async {
    isLoadingApi = true;
    apiError = null;
    notifyListeners();
    try {
      final fetched = await MealApiService.fetchRecipes(query);
      if (fetched.isNotEmpty) {
        _apiRecipes
          ..clear()
          ..addAll(fetched);
      }
    } catch (e) {
      apiError = e.toString();
    } finally {
      isLoadingApi = false;
      notifyListeners();
    }
  }

  void addRecipe(Recipe recipe) {
    _customRecipes.insert(0, recipe);
    notifyListeners();
  }
}
