// bloc/recipes_state.dart

import '../models/recipe.dart';

abstract class RecipesState {
  final List<Recipe> data;
  final List<Recipe> allRecipes;
  final Set<String> favoriteRecipeIds;
  final Set<String> userRecipeIds;
  final String selectedCategory;

  RecipesState({
    required this.data,
    required this.allRecipes,
    required this.favoriteRecipeIds,
    required this.userRecipeIds,
    this.selectedCategory = 'Всі',
  });
}

// Стан завантаження
class RecipesLoadingState extends RecipesState {
  RecipesLoadingState({
    required super.data,
    required super.allRecipes,
    required super.favoriteRecipeIds,
    required super.userRecipeIds,
    super.selectedCategory,
  });
}

// Стан успішного завантаження
class RecipesDataState extends RecipesState {
  RecipesDataState({
    required super.data,
    required super.allRecipes,
    required super.favoriteRecipeIds,
    required super.userRecipeIds,
    super.selectedCategory,
  });
}

// Стан помилки
class RecipesErrorState extends RecipesState {
  final String error;

  RecipesErrorState({
    required this.error,
    required super.data,
    required super.allRecipes,
    required super.favoriteRecipeIds,
    required super.userRecipeIds,
    super.selectedCategory,
  });
}
