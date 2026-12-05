import 'package:material_ui/material_ui.dart';
import '../Data/recipes.dart';
import '../Models/recipe.dart';
import '../Widgets/recipe_grid.dart';

class HomeScreen extends StatefulWidget {
  final bool Function(Recipe) isFavourite;
  final void Function(Recipe) onToggleFavourite;

  const HomeScreen({
    super.key,
    required this.isFavourite,
    required this.onToggleFavourite,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';
  String? _selectedCategory; // stretch goal: category filter chips

  List<String> get _categories =>
      recipes.map((r) => r.category).toSet().toList()..sort();

  List<Recipe> get _filtered {
    final q = _query.toLowerCase().trim();
    return recipes.where((r) {
      final matchesName = r.name.toLowerCase().contains(q);
      final matchesCategory =
          _selectedCategory == null || r.category == _selectedCategory;
      return matchesName && matchesCategory;
    }).toList();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final results = _filtered;

    return Scaffold(
      appBar: AppBar(title: const Text('RecipeRadar'), centerTitle: true),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
            child: TextField(
              controller: _controller,
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: 'Search recipes...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _query.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _controller.clear();
                          setState(() => _query = '');
                        },
                      ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              ),
            ),
          ),
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                for (final category in _categories)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(category),
                      selected: _selectedCategory == category,
                      onSelected: (selected) => setState(() =>
                          _selectedCategory = selected ? category : null),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: results.isEmpty
                ? const _EmptyState()
                : RecipeGrid(
                    recipes: results,
                    isFavourite: widget.isFavourite,
                    onToggleFavourite: widget.onToggleFavourite,
                  ),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.search_off, size: 64, color: Colors.grey.shade400),
          const SizedBox(height: 12),
          const Text('No recipes found',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text('Try a different search or category',
              style: TextStyle(color: Colors.grey.shade600)),
        ],
      ),
    );
  }
}
