# RecipeRadar 🍳

A Flutter recipe app with a recipe grid, live search and favourites.

Built by **Somu Maity** as part of the **SkillMe Flutter Internship Program** (Week 2 of 4).

---

## 📱 Screenshots

### Home – recipe grid
<img src="Screenshots/home.png" alt="Home screen with recipe grid" width="700">

### Live search with category filter
<img src="Screenshots/search.png" alt="Search results for chicken" width="700">

### Empty state – "No recipes found"
<img src="Screenshots/empty_state.png" alt="No recipes found message" width="700">

### Recipe detail with favourite heart
<img src="Screenshots/detail.png" alt="Chicken Handi recipe detail" width="700">

### Favourites tab
<img src="Screenshots/favourites.png" alt="Favourites tab with saved recipe" width="700">

---

## 🎥 Demo

[Watch the Week 2 demo video](ADD-YOUR-VIDEO-LINK-HERE)

---

## ✨ Features

**Week 1**
- Recipe grid built from a Dart list with `GridView.builder`
- Reusable `RecipeCard` widget and `Recipe` model
- Recipe detail screen with image, tags, ingredients and instructions

**Week 2**
- Tap a card to open its details (`Navigator.push`, recipe passed through the constructor)
- Live, case-insensitive search that filters the grid as you type
- "No recipes found" empty state
- Heart button on cards and the detail screen to favourite a recipe
- Bottom navigation with Home and Favourites tabs and a favourites counter badge
- Favourites state kept in the shared parent widget (`MainScreen`)
- Category filter chips (stretch goal)
- Responsive grid: 4 columns on wide screens, 2 on phones

## 🛠 Tech Stack
Flutter · Dart · Material 3

## 📁 Project Structure
```
lib/
├── main.dart
├── Data/recipes.dart
├── Models/recipe.dart
├── Screens/
│   ├── main_screen.dart
│   ├── home_screen.dart
│   ├── recipe_detail_screen.dart
│   └── favourites_screen.dart
└── Widgets/
    ├── recipe_card.dart
    └── recipe_grid.dart
```

## 🚀 Run it
```bash
git clone https://github.com/Somu2005-maity/RecipeRadar.git
cd RecipeRadar
flutter pub get
flutter run -d chrome
```

## 🔜 Coming next
- Week 3: real recipes from a public API
- Week 4: Provider, saved favourites and release

## 🙏 Credits
Recipe images from [TheMealDB](https://www.themealdb.com/) · Built during the [SkillMe](https://www.skill-meintern.in) Flutter internship

## 👤 Author
**Somu Maity** – [GitHub](https://github.com/Somu2005-maity)
