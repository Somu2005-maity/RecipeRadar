# RecipeRadar 🍳

A Flutter recipe app that shows a grid of recipes and a detailed recipe page.

Built by **Somu Maity** as part of the **SkillMe Flutter Internship Program** (Week 1 of 4).

---

## 📱 Screenshots

### Home screen – recipe grid
![Home screen](Screenshots/home.png)

### Recipe detail screen
| Chicken Handi | Spicy Arrabiata Penne |
|---------------|-----------------------|
| ![Chicken Handi](Screenshots/detail_chicken_handi.png) | ![Spicy Arrabiata Penne](Screenshots/detail_arrabiata_penne.png) |

---

## ✨ Features (Week 1)

- Home screen with a recipe grid built from a Dart list using `GridView.builder`
- Reusable `RecipeCard` widget with rounded corners and a fixed image height
- Recipe detail screen with a large image, category and area tags, an ingredients list and instructions
- Scrollable detail page
- Images loaded from the internet with `Image.network`
- Dart `Recipe` model class (id, name, category, area, imageUrl, ingredients, instructions)
- Hardcoded sample recipes

## 🛠 Tech Stack

- [Flutter](https://flutter.dev) and Dart
- Material 3

## 📁 Project Structure

```
lib/
├── main.dart
├── Data/
│   └── recipes.dart
├── Models/
│   └── recipe.dart
├── Screens/
│   ├── home_screen.dart
│   └── recipe_detail_screen.dart
└── Widgets/
    └── recipe_card.dart
```

## 🚀 Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed (run `flutter doctor` to check)
- An Android emulator, a phone connected by USB, or Google Chrome

### Run the app

```bash
git clone https://github.com/Somu2005-maity/RecipeRadar.git
cd RecipeRadar
flutter pub get
flutter run
```

To run in Chrome:

```bash
flutter run -d chrome
```

## 🔜 Coming next

- Week 2: navigation, search and favourites
- Week 3: real recipes from a public API
- Week 4: Provider, saved favourites and release

## 🙏 Credits

- Recipe images from [TheMealDB](https://www.themealdb.com/)
- Built during the [SkillMe](https://www.skill-meintern.in) Flutter internship

## 👤 Author

**Somu Maity** – [GitHub](https://github.com/Somu2005-maity)
