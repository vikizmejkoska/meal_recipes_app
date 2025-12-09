import 'package:flutter/material.dart';

import '../models/meal_summary.dart';
import '../services/favorites_service.dart';

class MealGridItem extends StatefulWidget {
  final MealSummary meal;
  final VoidCallback onTap;

  const MealGridItem({
    super.key,
    required this.meal,
    required this.onTap,
  });

  @override
  State<MealGridItem> createState() => _MealGridItemState();
}

class _MealGridItemState extends State<MealGridItem> {
  final FavoritesService _favoritesService = FavoritesService();
  late bool _isFavorite;

  @override
  void initState() {
    super.initState();
    _isFavorite = _favoritesService.isFavorite(widget.meal.id);
  }

  @override
  void didUpdateWidget(covariant MealGridItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.meal.id != widget.meal.id) {
      _isFavorite = _favoritesService.isFavorite(widget.meal.id);
    }
  }

  void _toggleFavorite() {
    setState(() {
      _favoritesService.toggleFavorite(widget.meal);
      _isFavorite = _favoritesService.isFavorite(widget.meal.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
      child: Card(
        elevation: 2,
        child: Stack(
          children: [
            // Главна содржина: слика + име
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: Image.network(
                      widget.meal.thumbnail,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Text(
                    widget.meal.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),

            // Heart икона горе десно
            Positioned(
              top: 2,
              right: 2,
              child: IconButton(
                iconSize: 20,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                icon: Icon(
                  _isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: _isFavorite ? Colors.red : Colors.grey,
                ),
                onPressed: _toggleFavorite,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
