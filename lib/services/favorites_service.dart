import '../models/meal_summary.dart';

/// Едноставен singleton сервис за омилени рецепти
class FavoritesService {
  FavoritesService._internal();
  static final FavoritesService _instance = FavoritesService._internal();

  factory FavoritesService() => _instance;

  final List<MealSummary> _favorites = [];

  /// Read-only листа – да не може директно да се менува однадвор
  List<MealSummary> get favorites => List.unmodifiable(_favorites);

  bool isFavorite(String id) {
    return _favorites.any((m) => m.id == id);
  }

  void toggleFavorite(MealSummary meal) {
    final index = _favorites.indexWhere((m) => m.id == meal.id);
    if (index >= 0) {
      // ако веќе е во омилени → тргни го
      _favorites.removeAt(index);
    } else {
      // ако не е → додади го
      _favorites.add(meal);
    }
  }
}
