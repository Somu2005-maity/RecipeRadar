import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../Models/recipe.dart';
import '../Providers/favourites_provider.dart';
import '../Screens/recipe_detail_screen.dart';
import 'recipe_card.dart';

/// Shared grid used by both the Home and Favourites tabs.
class RecipeGrid extends StatelessWidget {
  final List<Recipe> recipes;

  const RecipeGrid({
    super.key,
    required this.recipes,
  });

  @override
  Widget build(BuildContext context) {
    final favProvider = context.watch<FavouritesProvider>();

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 800 ? 4 : 2;
        return GridView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: recipes.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.72,
          ),
          itemBuilder: (context, index) {
            final recipe = recipes[index];
            return RecipeCard(
              recipe: recipe,
              isFavourite: favProvider.isFavourite(recipe),
              onFavouriteTap: () =>
                  context.read<FavouritesProvider>().toggleFavourite(recipe),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => RecipeDetailScreen(recipe: recipe),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
