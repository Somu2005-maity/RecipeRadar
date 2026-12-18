# RecipeRadar 📖🍳

A modern Flutter recipe discovery and meal-planning app with a **Book of Recipes** opening animation, **Dark Mode**, **Calorie Calculator**, **Activity History**, and **Weekly Meal & To-Do** planner.

---

## ✨ Features

- **Live TheMealDB API (Week 3)**: Fetches live recipes over HTTP (`http` package) with automatic offline fallback.
- **Book of Recipes Opening**: Animated 3D book-cover intro that opens into the app.
- **Login, OTP & Security**: Email/password sign-in with 6-digit OTP verification, **Continue as Guest**, and **Security & Privacy** settings (2-step OTP & 4-digit App PIN lock).
- **Dark & Light Mode**: Full Material 3 dark and light themes with instant toggle from the header or **More** menu.
- **Discover & Filter**: Search recipes by name and filter by category chips.
- **Add Recipe**: Create and save custom recipes with ingredients, calories (`kcal`), and step-by-step cooking instructions.
- **Recipe Details**: Collapsible hero image, checkable ingredients list, calorie badge, and numbered cooking instructions.
- **Favourites (Week 4 — Provider & Offline)**: Managed via `FavouritesProvider` (`ChangeNotifierProvider`) and persisted locally with `SharedPreferences` so saved recipes work offline and survive restarts.
- **Calorie Calculator & Everyday Food Tracker**: Calculate total meal calories by servings and log daily meals (`Breakfast`, `Lunch`, `Dinner`, `Snack`).
- **Activity History**: Track login history, recently viewed recipes, and newly added recipes.
- **Weekly Meal & To-Do**: Plan weekly meals (`Monday`–`Sunday`) with portion counts and completion checkboxes.
- **Feedback**: Rate the app (1–5 stars) and submit categorized feedback.
# RecipeRadar 🍳

A Flutter recipe finder that searches **real recipes** from the free [TheMealDB](https://www.themealdb.com/api.php) API and lets you save favourites.

Built by **Somu Maity** as part of the **SkillMe Flutter Internship Program** (Week 3 of 4).

---

## 📱 Screenshots

### Real recipes from the API
![Home](Screenshots/home.png)

### Search results
![Search](Screenshots/search.png)

### Loading, empty and error states
![No results](Screenshots/empty_state.png)
![Error with Retry](Screenshots/error_retry.png)

### Recipe detail from API data
![Detail](Screenshots/detail.png)

### Favourites
![Favourites](Screenshots/favourites.png)

---

## 🎥 Demo
[Watch the Week 3 demo video](ADD-YOUR-VIDEO-LINK-HERE)

---

## ✨ Features

**Week 1** - recipe grid, reusable card, detail screen, Dart model
**Week 2** - navigation, live search, favourites tab, bottom navigation

**Week 3 - Real recipes from a public API**
- Recipes load from TheMealDB with the `http` package
- JSON is parsed into Dart objects with `Recipe.fromJson`
- Ingredients and measures are built from `strIngredient1..20` / `strMeasure1..20`
- Search runs when you press the search button or Enter (not on every keystroke)
- `FutureBuilder` shows a loading spinner, the results, an empty state or an error
- Error state with a **Retry** button (no internet, timeout, bad status code)
- Handles the API's `{"meals": null}` response when nothing matches
- Random recipe button (stretch goal)
- The hardcoded sample recipes were removed

## 🌐 API used

[TheMealDB](https://www.themealdb.com/api.php) (free test key `1`)

| Purpose | Endpoint |
|---------|----------|
| Search | `https://www.themealdb.com/api/json/v1/1/search.php?s=chicken` |
| Random | `https://www.themealdb.com/api/json/v1/1/random.php` |

## 📁 Project Structure
```
lib/
├── main.dart
├── Models/recipe.dart              (fromJson added)
├── Providers/
│   └── favourites_provider.dart       # ChangeNotifier + SharedPreferences offline favourites
├── Services/recipe_api.dart        NEW - HTTP requests and error handling
├── Screens/
│   ├── main_screen.dart
│   ├── home_screen.dart            (FutureBuilder, search on submit, retry)
│   ├── recipe_detail_screen.dart
│   └── favourites_screen.dart
└── Widgets/
    ├── recipe_card.dart
    ├── recipe_grid.dart
    └── state_views.dart            NEW - empty / error message view
```

## 🛠 Tech Stack
Flutter · Dart · `http` · Material 3

## 🚀 Run it
```bash
git clone https://github.com/Somu2005-maity/RecipeRadar.git
cd RecipeRadar
flutter pub get
flutter run -d chrome
```

## 🔜 Coming next
- Week 4: Provider, saved favourites and release

## 🙏 Credits
Recipe data and images from [TheMealDB](https://www.themealdb.com/) · Built during the [SkillMe](https://www.skill-meintern.in) Flutter internship

## 👤 Author
**Somu Maity** - [GitHub](https://github.com/Somu2005-maity)

---

## 📸 Screenshots

| Book Cover | Discover (Dark Mode) |
| :---: | :---: |
| ![Book Cover](Screenshots/book_cover.png) | ![Discover](Screenshots/discover.png) |

| Recipe Details | More Menu |
| :---: | :---: |
| ![Recipe Details](Screenshots/detail.png) | ![More Menu](Screenshots/more.png) |

---

## 🚀 Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart `^3.14.0`)

### Installation & Run
1. **Clone the repository**
   ```bash
   git clone https://github.com/<your-username>/RecipeRadar.git
   cd RecipeRadar
   ```
2. **Install dependencies**
   ```bash
   flutter pub get
   ```
3. **Run the app**
   ```bash
   flutter run
   ```
   *(For web: `flutter run -d chrome`)*

---

## 📁 Project Structure

```text
lib/
├── main.dart                          # App entry point, Light & Dark Material 3 themes
├── Data/
│   ├── app_state.dart                 # Shared state for custom recipes & activity history
│   └── recipes.dart                   # Built-in recipe dataset
├── Models/
│   └── recipe.dart                    # Recipe data model (with calories)
├── Providers/
│   └── favourites_provider.dart       # ChangeNotifier + SharedPreferences offline favourites
├── Services/
│   └── meal_api_service.dart          # TheMealDB HTTP REST API client
├── Screens/
│   ├── book_cover_screen.dart         # 3D Book of Recipes opening animation
│   ├── login_screen.dart              # Sign in, 6-digit OTP & Guest access
│   ├── main_screen.dart               # Bottom NavigationBar (Discover, Favourites, More)
│   ├── home_screen.dart               # Search, category chips, recipe grid, Add Recipe FAB
│   ├── favourites_screen.dart         # Saved recipes tab
│   ├── recipe_detail_screen.dart      # Hero image, checkable ingredients, numbered steps
│   ├── add_recipe_screen.dart         # Form to add custom recipes
│   ├── more_screen.dart               # Profile, Dark Mode toggle, tools & sign out
│   ├── history_screen.dart            # Viewed, Login, and Added recipe history
│   ├── calorie_calculator_screen.dart # Meal & serving calorie calculator
│   ├── food_tracker_screen.dart       # Everyday food & calorie intake tracker
│   ├── weekly_meal_todo_screen.dart   # Weekly meal & portion to-do planner
│   ├── feedback_screen.dart           # Star rating & feedback form
│   └── security_screen.dart           # 2-Step OTP & App PIN Lock settings
└── Widgets/
    ├── recipe_card.dart               # Modern recipe card with Hero image & favourite toggle
    └── recipe_grid.dart               # Responsive 2-column / 4-column grid
```

---

## 🛠️ Built With & Credits
- **Flutter** & **Material 3**
- **Provider** (`provider`) for state management
- **Shared Preferences** (`shared_preferences`) for offline favourites persistence
- **HTTP** (`http`) for live recipe fetching
- **Recipe Data & Images**: Powered by [TheMealDB API](https://www.themealdb.com/)
