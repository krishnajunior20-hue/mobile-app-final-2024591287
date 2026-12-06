# Krishna Kitchen

A Flutter recipe app that lets you browse meal categories, search for meals,
read full recipes, and save favorites on your device. Recipe data comes from
[TheMealDB](https://www.themealdb.com/).

- **Name:** Krishna Poudel
- **Student ID:** 2024591287
- **App name:** Krishna Kitchen
- **Course:** Mobile App Design (Flutter), Semester 2026-2, Final Project

## Flutter version

```
Flutter 3.50.0 • channel stable • https://github.com/flutter/flutter.git
```

## Features

- Home screen with a grid of meal categories
- Meal list for each category
- Meal detail with image, category, area, ingredients with measures, and instructions
- Search meals by name, with a message when nothing is found
- Favorites saved on the device with `shared_preferences`
- Bottom navigation bar with Home, Search and Favorites tabs
- Loading indicator, and an error message with a Retry button when the request fails
- About screen with my name, student ID and photo

## Optional extensions

None implemented.

## How to run

1. Install the Flutter SDK and set up an Android emulator.
2. Clone the repository:
   ```
   git clone https://github.com/krishnajunior20-hue/mobile-app-final-2024591287.git
   cd mobile-app-final-2024591287
   ```
3. Get the packages:
   ```
   flutter pub get
   ```
4. Start an emulator, then run:
   ```
   flutter run
   ```

## Screenshots

| Home | Meal detail | Favorites |
| --- | --- | --- |
| ![Home](screenshots/home.png) | ![Meal detail](screenshots/meal_detail.png) | ![Favorites](screenshots/favorites.png) |

## Project structure

```
lib/
  main.dart
  models/      category.dart, meal.dart
  services/    meal_api.dart, favorites_storage.dart
  screens/     main_screen.dart, home_screen.dart, meal_list_screen.dart,
               meal_detail_screen.dart, search_screen.dart,
               favorites_screen.dart, about_screen.dart
```