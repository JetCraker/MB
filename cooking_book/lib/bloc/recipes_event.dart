// bloc/recipes_event.dart

import '../models/recipe.dart';

abstract class RecipesEvent {}

// Подія для завантаження рецептів
class RefreshRecipesEvent extends RecipesEvent {}

// Подія для пошуку рецептів
class SearchRecipesEvent extends RecipesEvent {
  final String query;

  SearchRecipesEvent(this.query);
}

// Подія для фільтрації за категорією
class FilterByCategoryEvent extends RecipesEvent {
  final String category;

  FilterByCategoryEvent(this.category);
}

// Подія для сортування
class SortRecipesEvent extends RecipesEvent {
  final RecipeSortType sortType;

  SortRecipesEvent(this.sortType);
}

// Додавання нового рецепту користувачем
class AddRecipeEvent extends RecipesEvent {
  final Recipe recipe;

  AddRecipeEvent(this.recipe);
}

// Оновлення існуючого рецепта користувача
class UpdateRecipeEvent extends RecipesEvent {
  final Recipe recipe;

  UpdateRecipeEvent(this.recipe);
}

// Видалення рецепта користувача
class DeleteRecipeEvent extends RecipesEvent {
  final String recipeId;

  DeleteRecipeEvent(this.recipeId);
}

// Перемикання рецепта в улюблені
class ToggleFavoriteEvent extends RecipesEvent {
  final String recipeId;

  ToggleFavoriteEvent(this.recipeId);
}

// Типи сортування
enum RecipeSortType {
  nameAsc,
  nameDesc,
  ratingDesc,
  caloriesAsc,
  timeAsc,
}
