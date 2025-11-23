import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/meal_category.dart';
import '../models/meal_summary.dart';
import '../models/meal_detail.dart';

class ApiService {
  static const String _baseUrl = 'www.themealdb.com';

  static Future<List<MealCategory>> getCategories() async {
    final uri = Uri.https(_baseUrl, '/api/json/v1/1/categories.php');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> list = data['categories'] ?? [];
      return list.map((e) => MealCategory.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load categories');
    }
  }

  static Future<List<MealSummary>> getMealsByCategory(String category) async {
    final uri = Uri.https(
      _baseUrl,
      '/api/json/v1/1/filter.php',
      {'c': category},
    );
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> list = data['meals'] ?? [];
      return list.map((e) => MealSummary.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load meals for category');
    }
  }

  /// search.php?s={query}
  static Future<List<MealDetail>> searchMeals(String query) async {
    final uri = Uri.https(
      _baseUrl,
      '/api/json/v1/1/search.php',
      {'s': query},
    );
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic>? list = data['meals'];
      if (list == null) return [];
      return list.map((e) => MealDetail.fromJson(e)).toList();
    } else {
      throw Exception('Failed to search meals');
    }
  }

  /// lookup.php?i={id}
  static Future<MealDetail> getMealDetail(String id) async {
    final uri = Uri.https(
      _baseUrl,
      '/api/json/v1/1/lookup.php',
      {'i': id},
    );
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> list = data['meals'] ?? [];
      if (list.isEmpty) {
        throw Exception('Meal not found');
      }
      return MealDetail.fromJson(list.first);
    } else {
      throw Exception('Failed to load meal detail');
    }
  }

  /// random.php
  static Future<MealDetail> getRandomMeal() async {
    final uri = Uri.https(_baseUrl, '/api/json/v1/1/random.php');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> list = data['meals'] ?? [];
      if (list.isEmpty) {
        throw Exception('No random meal found');
      }
      return MealDetail.fromJson(list.first);
    } else {
      throw Exception('Failed to load random meal');
    }
  }
}
