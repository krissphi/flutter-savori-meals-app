# Savori

<p align="center">
  <img src="assets/icon/app_icon.png" alt="Savori Icon" width="120"/>
</p>

A Flutter recipe and meal management application.

## Features

- Browse recipes by category
- View detailed recipe instructions
- Save favorite recipes
- Search for meals

## Screenshots

<p align="center">
  <img src="assets/screenshots/home.png" alt="Home Screen" width="200"/>
  <img src="assets/screenshots/categories.png" alt="Categories" width="200"/>
  <img src="assets/screenshots/meals.png" alt="Meals List" width="200"/>
  <img src="assets/screenshots/detail.png" alt="Recipe Detail" width="200"/>
</p>

## Getting Started

### Prerequisites

- Flutter SDK (3.0 or higher)
- Dart SDK
- Android Studio / VS Code
- For iOS development: Xcode
- For Android development: Android SDK

### Installation

1. Clone the repository

```bash
git clone https://github.com/krissphi/flutter-savori-meals-app.git
cd savori
```

2. Install dependencies

```bash
flutter pub get
```

3. Run the app

```bash
flutter run
```

## Build

### Android APK

```bash
flutter build apk
```

### iOS

```bash
flutter build ios
```

### Web

```bash
flutter build web --release
```

### Windows

```bash
flutter build windows
```

### Linux

```bash
flutter build linux
```

### macOS

```bash
flutter build macos
```

## Project Structure

```
lib/
├── main.dart
├── core/
│   ├── hive/          # Local storage
│   ├── navigation/    # Navigation logic
│   ├── services/      # App services
│   └── utils/         # Utility functions
└── feature/
    ├── category/      # Category feature
    ├── favorite/      # Favorites management
    ├── home/          # Home screen
    └── meals/         # Meals and recipes
```

## Technologies

- Flutter
- Dart
- Hive (Local storage)
- TheMealDB API

## API

This application uses [TheMealDB API](https://www.themealdb.com/api.php) to fetch recipe data.

### API Endpoints Used

- Get categories: `https://www.themealdb.com/api/json/v1/1/categories.php`
- Get meals by category: `https://www.themealdb.com/api/json/v1/1/filter.php?c={category}`
- Get meal details: `https://www.themealdb.com/api/json/v1/1/lookup.php?i={id}`
- Search meals: `https://www.themealdb.com/api/json/v1/1/search.php?s={query}`

## License

This project is available for personal and educational use.
