import 'package:material_ui/material_ui.dart';
import '../Models/recipe.dart';
import 'favourites_screen.dart';
import 'home_screen.dart';

/// Parent widget that owns the favourites list so both tabs share the same data.
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  final List<Recipe> _favourites = [];

  bool _isFavourite(Recipe recipe) =>
      _favourites.any((r) => r.id == recipe.id);

  void _toggleFavourite(Recipe recipe) {
    setState(() {
      if (_isFavourite(recipe)) {
        _favourites.removeWhere((r) => r.id == recipe.id);
      } else {
        _favourites.add(recipe);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack keeps the Home tab's search text when switching tabs
      body: IndexedStack(
        index: _currentIndex,
        children: [
          HomeScreen(
            isFavourite: _isFavourite,
            onToggleFavourite: _toggleFavourite,
          ),
          FavouritesScreen(
            favourites: _favourites,
            isFavourite: _isFavourite,
            onToggleFavourite: _toggleFavourite,
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Badge(
              isLabelVisible: _favourites.isNotEmpty,
              label: Text('${_favourites.length}'),
              child: const Icon(Icons.favorite),
            ),
            label: 'Favourites',
          ),
        ],
      ),
    );
  }
}
