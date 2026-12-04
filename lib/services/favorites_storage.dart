import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/meal.dart';

class FavoritesStorage {
  static const String _key = 'favorites';

  Future<List<Meal>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> saved = prefs.getStringList(_key) ?? [];
    return saved.map((item) => Meal.fromJson(jsonDecode(item))).toList();
  }

  Future<bool> isFavorite(String id) async {
    final favorites = await getFavorites();
    return favorites.any((meal) => meal.id == id);
  }

  // Adds the meal if it is not saved, removes it if it is.
  // Returns true if the meal is a favorite after the change.
  Future<bool> toggleFavorite(Meal meal) async {
    final favorites = await getFavorites();
    final exists = favorites.any((item) => item.id == meal.id);
    if (exists) {
      favorites.removeWhere((item) => item.id == meal.id);
    } else {
      favorites.add(meal);
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _key,
      favorites.map((item) => jsonEncode(item.toJson())).toList(),
    );
    return !exists;
  }
}