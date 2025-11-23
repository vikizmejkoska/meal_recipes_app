import 'package:flutter/material.dart';

import '../models/meal_summary.dart';
import '../services/api_service.dart';
import '../widgets/meal_grid_item.dart';
import 'meal_detail_screen.dart';
import '../models/meal_detail.dart';

class MealsByCategoryScreen extends StatefulWidget {
  final String categoryName;

  const MealsByCategoryScreen({
    super.key,
    required this.categoryName,
  });

  @override
  State<MealsByCategoryScreen> createState() => _MealsByCategoryScreenState();
}

class _MealsByCategoryScreenState extends State<MealsByCategoryScreen> {
  List<MealSummary> _meals = [];
  List<MealSummary> _displayedMeals = [];
  bool _isLoading = true;
  String _error = '';
  final TextEditingController _searchController = TextEditingController();
  bool _isSearchingFromApi = false;

  @override
  void initState() {
    super.initState();
    _loadMeals();
    _searchController.addListener(_onSearchLocal);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadMeals() async {
    try {
      final list =
      await ApiService.getMealsByCategory(widget.categoryName);
      setState(() {
        _meals = list;
        _displayedMeals = list;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  /// Локално пребарување во вчитаната листа (брзо)
  void _onSearchLocal() {
    final query = _searchController.text.toLowerCase();
    if (query.isEmpty) {
      setState(() {
        _displayedMeals = _meals;
      });
      return;
    }

    setState(() {
      _displayedMeals = _meals
          .where((m) => m.name.toLowerCase().contains(query))
          .toList();
    });
  }

  /// Пример употреба на search.php?s={query} + филтрирање по категорија
  Future<void> _searchUsingApi() async {
    final query = _searchController.text.trim();
    if (query.isEmpty) {
      return;
    }

    setState(() {
      _isSearchingFromApi = true;
    });

    try {
      final List<MealDetail> results =
      await ApiService.searchMeals(query);
      final filtered = results
          .where(
              (m) => m.category.toLowerCase() ==
              widget.categoryName.toLowerCase())
          .map(
            (m) => MealSummary(
          id: m.id,
          name: m.name,
          thumbnail: m.thumbnail,
        ),
      )
          .toList();

      setState(() {
        _displayedMeals = filtered;
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error searching: $e')),
      );
    } finally {
      setState(() {
        _isSearchingFromApi = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final list = _displayedMeals;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.categoryName),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _error.isNotEmpty
          ? Center(child: Text(_error))
          : Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: const InputDecoration(
                      labelText: 'Search meals in category',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.search),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: _isSearchingFromApi
                      ? null
                      : _searchUsingApi,
                  icon: _isSearchingFromApi
                      ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                    ),
                  )
                      : const Icon(Icons.cloud_sync),
                  tooltip: 'Search via API',
                )
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: list.length,
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 6,
                mainAxisSpacing: 6,
                childAspectRatio: 0.7,
              ),
              itemBuilder: (context, index) {
                final meal = list[index];
                return MealGridItem(
                  meal: meal,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => MealDetailScreen(
                          mealId: meal.id,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
