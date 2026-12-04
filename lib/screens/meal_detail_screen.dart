import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/favorites_storage.dart';
import '../services/meal_api.dart';

class MealDetailScreen extends StatefulWidget {
  final String mealId;
  final String mealName;
  const MealDetailScreen({
    super.key,
    required this.mealId,
    required this.mealName,
  });

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final MealApi _api = MealApi();
  final FavoritesStorage _storage = FavoritesStorage();
  Meal? _meal;
  bool _isFavorite = false;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadMeal();
  }

  Future<void> _loadMeal() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final meal = await _api.fetchMealById(widget.mealId);
      final favorite = await _storage.isFavorite(meal.id);
      setState(() {
        _meal = meal;
        _isFavorite = favorite;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = 'Could not load the recipe. Check your internet connection.';
        _isLoading = false;
      });
    }
  }

  Future<void> _toggleFavorite() async {
    final meal = _meal;
    if (meal == null) return;
    final nowFavorite = await _storage.toggleFavorite(meal);
    setState(() {
      _isFavorite = nowFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget body;
    if (_isLoading) {
      body = const Center(child: CircularProgressIndicator());
    } else if (_error != null) {
      body = Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_error!),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: _loadMeal, child: const Text('Retry')),
          ],
        ),
      );
    } else {
      final meal = _meal!;
      body = SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(meal.imageUrl),
            const SizedBox(height: 12),
            Text(
              meal.name,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text('Category: ${meal.category}'),
            Text('Area: ${meal.area}'),
            const SizedBox(height: 16),
            Text(
              'Ingredients',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            for (final item in meal.ingredients) Text('• $item'),
            const SizedBox(height: 16),
            Text(
              'Instructions',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(meal.instructions),
          ],
        ),
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.mealName),
        actions: [
          if (_meal != null)
            IconButton(
              icon: Icon(
                _isFavorite ? Icons.favorite : Icons.favorite_border,
                color: _isFavorite ? Colors.red : null,
              ),
              onPressed: _toggleFavorite,
            ),
        ],
      ),
      body: body,
    );
  }
}