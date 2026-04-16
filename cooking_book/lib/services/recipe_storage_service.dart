import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/recipe.dart';

class RecipeStorageService {
  static const _userRecipesKey = 'user_recipes_v1';
  static const _favoriteIdsKey = 'favorite_recipe_ids_v1';

  Future<List<Recipe>> loadUserRecipes() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_userRecipesKey) ?? <String>[];

    return raw
        .map((value) =>
            Recipe.fromJson(jsonDecode(value) as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveUserRecipes(List<Recipe> recipes) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = recipes.map((recipe) => jsonEncode(recipe.toJson())).toList();
    await prefs.setStringList(_userRecipesKey, raw);
  }

  Future<Set<String>> loadFavoriteRecipeIds() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_favoriteIdsKey) ?? <String>[];
    return raw.toSet();
  }

  Future<void> saveFavoriteRecipeIds(Set<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_favoriteIdsKey, ids.toList());
  }
}
