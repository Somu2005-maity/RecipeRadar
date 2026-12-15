import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../Providers/favourites_provider.dart';
import 'favourites_screen.dart';
import 'home_screen.dart';
import 'more_screen.dart';

/// Parent widget that hosts the 3 main tabs.
class MainScreen extends StatefulWidget {
  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;
  final String? userEmail;

  const MainScreen({
    super.key,
    required this.themeMode,
    required this.onToggleTheme,
    this.userEmail,
  });

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final favCount = context.watch<FavouritesProvider>().favourites.length;

    return Scaffold(
      // IndexedStack keeps the Home tab's search text when switching tabs
      body: IndexedStack(
        index: _currentIndex,
        children: [
          HomeScreen(onToggleTheme: widget.onToggleTheme),
          const FavouritesScreen(),
          MoreScreen(
            themeMode: widget.themeMode,
            onToggleTheme: widget.onToggleTheme,
            userEmail: widget.userEmail,
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.white.withValues(alpha: 0.08)
                  : Colors.black.withValues(alpha: 0.06),
            ),
          ),
        ),
        child: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: (i) => setState(() => _currentIndex = i),
          destinations: [
            const NavigationDestination(
              icon: Icon(Icons.explore_outlined),
              selectedIcon: Icon(Icons.explore),
              label: 'Discover',
            ),
            NavigationDestination(
              icon: Badge(
                isLabelVisible: favCount > 0,
                label: Text('$favCount'),
                child: const Icon(Icons.favorite_outline),
              ),
              selectedIcon: Badge(
                isLabelVisible: favCount > 0,
                label: Text('$favCount'),
                child: const Icon(Icons.favorite),
              ),
              label: 'Favourites',
            ),
            const NavigationDestination(
              icon: Icon(Icons.menu_rounded),
              selectedIcon: Icon(Icons.menu_open_rounded),
              label: 'More',
            ),
          ],
        ),
      ),
    );
  }
}
