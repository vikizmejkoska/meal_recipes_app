import 'package:flutter/material.dart';

import '../models/meal_summary.dart';
import '../services/favorites_service.dart';
import '../widgets/meal_grid_item.dart';
import 'meal_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  FavoritesService get _favoritesService => FavoritesService();

  @override
  Widget build(BuildContext context) {
    final List<MealSummary> favorites = _favoritesService.favorites;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite Meals'),
      ),
      body: favorites.isEmpty
          ? const Center(
        child: Text(
          'Немаш додадено омилени рецепти.',
          style: TextStyle(fontSize: 16),
        ),
      )
          : GridView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: favorites.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: 0.8,
        ),
        itemBuilder: (context, index) {
          final meal = favorites[index];
          return MealGridItem(
            meal: meal,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => MealDetailScreen(mealId: meal.id),
                ),
              ).then((_) {

                setState(() {});
              });
            },
          );
        },
      ),
    );
  }
}
