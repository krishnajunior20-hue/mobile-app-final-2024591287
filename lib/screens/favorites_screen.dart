import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/favorites_storage.dart';
import 'meal_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => FavoritesScreenState();
}

class FavoritesScreenState extends State<FavoritesScreen> {
  final FavoritesStorage _storage = FavoritesStorage();
  List<Meal> _favorites = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    final favorites = await _storage.getFavorites();
    if (!mounted) return;
    setState(() {
      _favorites = favorites;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_favorites.isEmpty) {
      return const Center(
        child: Text('No favorites yet. Tap the heart on a recipe to save it.'),
      );
    }
    return ListView.builder(
      itemCount: _favorites.length,
      itemBuilder: (context, index) {
        final meal = _favorites[index];
        return ListTile(
          leading: Image.network(meal.imageUrl, width: 56, height: 56),
          title: Text(meal.name),
          subtitle: Text('${meal.category} • ${meal.area}'),
          onTap: () async {
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MealDetailScreen(
                  mealId: meal.id,
                  mealName: meal.name,
                ),
              ),
            );
            loadFavorites();
          },
        );
      },
    );
  }
}