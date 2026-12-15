import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'Providers/favourites_provider.dart';
import 'Screens/book_cover_screen.dart';

void main() => runApp(const RecipeRadarApp());

class RecipeRadarApp extends StatefulWidget {
  const RecipeRadarApp({super.key});

  @override
  State<RecipeRadarApp> createState() => _RecipeRadarAppState();
}

class _RecipeRadarAppState extends State<RecipeRadarApp> {
  ThemeMode _themeMode = ThemeMode.dark;

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    const seedColor = Color(0xFFE85D04);

    final lightScheme = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: Brightness.light,
      surface: const Color(0xFFFAF8F5),
    );

    final darkScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFFFF7A2F),
      brightness: Brightness.dark,
      surface: const Color(0xFF141210),
    );

    const baseTextTheme = TextTheme(
      headlineMedium: TextStyle(
        fontWeight: FontWeight.w800,
        letterSpacing: -0.5,
      ),
      titleLarge: TextStyle(
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
      ),
      titleMedium: TextStyle(
        fontWeight: FontWeight.w600,
        letterSpacing: -0.1,
      ),
      bodyLarge: TextStyle(height: 1.5),
      bodyMedium: TextStyle(height: 1.45),
    );

    return ChangeNotifierProvider(
      create: (_) => FavouritesProvider()..loadFavourites(),
      child: MaterialApp(
      title: 'RecipeRadar',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: lightScheme,
        textTheme: baseTextTheme,
        scaffoldBackgroundColor: const Color(0xFFFAF8F5),
        cardTheme: CardThemeData(
          color: Colors.white,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: Colors.black.withValues(alpha: 0.06)),
          ),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          indicatorColor: seedColor.withValues(alpha: 0.14),
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            final isSelected = states.contains(WidgetState.selected);
            return TextStyle(
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected ? seedColor : const Color(0xFF78716C),
            );
          }),
          iconTheme: WidgetStateProperty.resolveWith((states) {
            final isSelected = states.contains(WidgetState.selected);
            return IconThemeData(
              color: isSelected ? seedColor : const Color(0xFF78716C),
            );
          }),
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: darkScheme,
        textTheme: baseTextTheme,
        scaffoldBackgroundColor: const Color(0xFF141210),
        cardTheme: CardThemeData(
          color: const Color(0xFF1F1B18),
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
          ),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: const Color(0xFF1A1714),
          surfaceTintColor: Colors.transparent,
          indicatorColor: const Color(0xFFFF7A2F).withValues(alpha: 0.2),
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            final isSelected = states.contains(WidgetState.selected);
            return TextStyle(
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected
                  ? const Color(0xFFFF7A2F)
                  : const Color(0xFFA8A29E),
            );
          }),
          iconTheme: WidgetStateProperty.resolveWith((states) {
            final isSelected = states.contains(WidgetState.selected);
            return IconThemeData(
              color: isSelected
                  ? const Color(0xFFFF7A2F)
                  : const Color(0xFFA8A29E),
            );
          }),
        ),
      ),
      home: BookCoverScreen(
        themeMode: _themeMode,
        onToggleTheme: _toggleTheme,
      ),
    ),
    );
  }
}
