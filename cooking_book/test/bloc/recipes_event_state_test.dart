import 'package:cooking_book/bloc/recipes_event.dart';
import 'package:cooking_book/bloc/recipes_state.dart';
import 'package:cooking_book/models/recipe.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('RecipesEvent', () {
    test('constructors keep payload', () {
      final search = SearchRecipesEvent('q');
      final filter = FilterByCategoryEvent('cat');
      final sort = SortRecipesEvent(RecipeSortType.timeAsc);
      final recipe = Recipe(
        id: '1',
        name: 'A',
        category: 'C',
        time: '10',
        calories: 100,
        rating: 4,
        emoji: '🍲',
      );
      final add = AddRecipeEvent(recipe);
      final update = UpdateRecipeEvent(recipe);
      final delete = DeleteRecipeEvent('1');
      final toggle = ToggleFavoriteEvent('1');

      expect(search.query, 'q');
      expect(filter.category, 'cat');
      expect(sort.sortType, RecipeSortType.timeAsc);
      expect(add.recipe.id, '1');
      expect(update.recipe.name, 'A');
      expect(delete.recipeId, '1');
      expect(toggle.recipeId, '1');
      expect(RefreshRecipesEvent(), isA<RefreshRecipesEvent>());
    });
  });

  group('RecipesState', () {
    final data = [
      Recipe(
        id: '1',
        name: 'A',
        category: 'C',
        time: '10',
        calories: 100,
        rating: 4,
        emoji: '🍲',
      ),
    ];

    test('loading/data/error states expose fields', () {
      final loading = RecipesLoadingState(
        data: data,
        allRecipes: data,
        favoriteRecipeIds: const {'1'},
        userRecipeIds: const {'1'},
        selectedCategory: 'C',
      );
      final success = RecipesDataState(
        data: data,
        allRecipes: data,
        favoriteRecipeIds: const {'1'},
        userRecipeIds: const {'1'},
        selectedCategory: 'C',
      );
      final error = RecipesErrorState(
        error: 'boom',
        data: data,
        allRecipes: data,
        favoriteRecipeIds: const {'1'},
        userRecipeIds: const {'1'},
        selectedCategory: 'C',
      );

      expect(loading.selectedCategory, 'C');
      expect(success.favoriteRecipeIds.contains('1'), true);
      expect(error.error, 'boom');
      expect(error.userRecipeIds.contains('1'), true);
    });
  });
}
