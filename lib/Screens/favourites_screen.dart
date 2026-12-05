import 'package:material_ui/material_ui.dart';
import '../Models/recipe.dart';
import '../Widgets/recipe_grid.dart';

class FavouritesScreen extends StatelessWidget {
  final List<Recipe> favourites;
  final bool Function(Recipe) isFavourite;
  final void Function(Recipe) onToggleFavourite;

  const FavouritesScreen({
    super.key,
    required this.favourites,
    required this.isFavourite,
    required this.onToggleFavourite,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favourites'), centerTitle: true),
      body: favourites.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.favorite_border,
                      size: 64, color: Colors.grey.shade400),
                  const SizedBox(height: 12),
                  const Text('No favourites yet',
                      style: TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text('Tap the heart on a recipe to save it',
                      style: TextStyle(color: Colors.grey.shade600)),
                ],
              ),
            )
          : RecipeGrid(
              recipes: favourites,
              isFavourite: isFavourite,
              onToggleFavourite: onToggleFavourite,
            ),
    );
  }
}
