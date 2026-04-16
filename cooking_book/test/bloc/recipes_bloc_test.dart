import 'package:bloc_test/bloc_test.dart';
import 'package:cooking_book/bloc/recipes_bloc.dart';
import 'package:cooking_book/bloc/recipes_event.dart';
import 'package:cooking_book/bloc/recipes_state.dart';
import 'package:cooking_book/models/recipe.dart';
import 'package:cooking_book/services/recipe_storage_service.dart';
import 'package:flutter_test/flutter_test.dart';

class InMemoryRecipeStorageService extends RecipeStorageService {
  InMemoryRecipeStorageService({
    List<Recipe>? userRecipes,
    Set<String>? favoriteIds,
  })  : _userRecipes = List<Recipe>.from(userRecipes ?? const []),
        _favoriteIds = Set<String>.from(favoriteIds ?? const <String>{});

  List<Recipe> _userRecipes;
  Set<String> _favoriteIds;

  @override
  Future<List<Recipe>> loadUserRecipes() async =>
      List<Recipe>.from(_userRecipes);

  @override
  Future<void> saveUserRecipes(List<Recipe> recipes) async {
    _userRecipes = List<Recipe>.from(recipes);
  }

  @override
  Future<Set<String>> loadFavoriteRecipeIds() async =>
      Set<String>.from(_favoriteIds);

  @override
  Future<void> saveFavoriteRecipeIds(Set<String> ids) async {
    _favoriteIds = Set<String>.from(ids);
  }
}

class ThrowingRecipeStorageService extends RecipeStorageService {
  @override
  Future<List<Recipe>> loadUserRecipes() async {
    throw Exception('load failed');
  }

  @override
  Future<Set<String>> loadFavoriteRecipeIds() async {
    throw Exception('load failed');
  }
}

Recipe testRecipe({String id = 'u-1', String name = 'My Recipe'}) {
  return Recipe(
    id: id,
    name: name,
    category: 'Test Category',
    time: '25 min',
    calories: 250,
    rating: 4.0,
    emoji: '🍲',
    difficulty: 'Easy',
    servings: 2,
    ingredients: const ['Item 1'],
    steps: const ['Step 1'],
  );
}

void main() {
  group('RecipesBloc', () {
    test('can be created with default storage service', () async {
      final bloc = RecipesBloc();
      expect(bloc.state, isA<RecipesDataState>());
      await bloc.close();
    });

    blocTest<RecipesBloc, RecipesState>(
      'refresh loads base recipes and emits loading -> data',
      build: () => RecipesBloc(
        storageService: InMemoryRecipeStorageService(),
        refreshDelay: Duration.zero,
        sortDelay: Duration.zero,
      ),
      act: (bloc) => bloc.add(RefreshRecipesEvent()),
      wait: const Duration(milliseconds: 20),
      expect: () => [
        isA<RecipesLoadingState>(),
        isA<RecipesDataState>().having((s) => s.allRecipes.length,
            'allRecipes.length', greaterThanOrEqualTo(10)),
      ],
    );

    blocTest<RecipesBloc, RecipesState>(
      'add recipe stores as user recipe',
      build: () => RecipesBloc(
        storageService: InMemoryRecipeStorageService(),
        refreshDelay: Duration.zero,
        sortDelay: Duration.zero,
      ),
      act: (bloc) => bloc.add(AddRecipeEvent(testRecipe())),
      expect: () => [
        isA<RecipesDataState>()
            .having((s) => s.userRecipeIds.contains('u-1'),
                'userRecipeIds contains new id', true)
            .having((s) => s.allRecipes.any((r) => r.id == 'u-1'),
                'contains recipe', true),
      ],
    );

    blocTest<RecipesBloc, RecipesState>(
      'update recipe changes only user recipe',
      build: () => RecipesBloc(
        storageService:
            InMemoryRecipeStorageService(userRecipes: [testRecipe()]),
        refreshDelay: Duration.zero,
        sortDelay: Duration.zero,
      ),
      act: (bloc) {
        bloc.add(RefreshRecipesEvent());
        bloc.add(UpdateRecipeEvent(testRecipe(name: 'Updated Recipe')));
      },
      skip: 1,
      expect: () => [
        isA<RecipesDataState>().having(
            (s) => s.allRecipes.any((r) => r.name == 'Updated Recipe'),
            'updated name exists',
            true),
      ],
    );

    blocTest<RecipesBloc, RecipesState>(
      'delete recipe removes it and clears favorite id',
      build: () => RecipesBloc(
        storageService: InMemoryRecipeStorageService(
          userRecipes: [testRecipe()],
          favoriteIds: {'u-1'},
        ),
        refreshDelay: Duration.zero,
        sortDelay: Duration.zero,
      ),
      act: (bloc) {
        bloc.add(RefreshRecipesEvent());
        bloc.add(DeleteRecipeEvent('u-1'));
      },
      skip: 1,
      expect: () => [
        isA<RecipesDataState>()
            .having((s) => s.allRecipes.any((r) => r.id == 'u-1'),
                'recipe removed', false)
            .having((s) => s.favoriteRecipeIds.contains('u-1'),
                'favorite removed', false),
      ],
    );

    blocTest<RecipesBloc, RecipesState>(
      'toggle favorite adds id',
      build: () => RecipesBloc(
        storageService: InMemoryRecipeStorageService(),
        refreshDelay: Duration.zero,
        sortDelay: Duration.zero,
      ),
      act: (bloc) async {
        bloc.add(RefreshRecipesEvent());
        await Future<void>.delayed(const Duration(milliseconds: 10));
        bloc.add(ToggleFavoriteEvent('1'));
      },
      wait: const Duration(milliseconds: 20),
      skip: 2,
      expect: () => [
        isA<RecipesDataState>().having(
            (s) => s.favoriteRecipeIds.contains('1'), 'toggle add', true),
      ],
    );

    blocTest<RecipesBloc, RecipesState>(
      'toggle favorite removes existing id',
      build: () => RecipesBloc(
        storageService: InMemoryRecipeStorageService(favoriteIds: {'1'}),
        refreshDelay: Duration.zero,
        sortDelay: Duration.zero,
      ),
      act: (bloc) async {
        bloc.add(RefreshRecipesEvent());
        await Future<void>.delayed(const Duration(milliseconds: 10));
        bloc.add(ToggleFavoriteEvent('1'));
      },
      wait: const Duration(milliseconds: 20),
      skip: 2,
      expect: () => [
        isA<RecipesDataState>().having(
            (s) => s.favoriteRecipeIds.contains('1'), 'toggle remove', false),
      ],
    );

    blocTest<RecipesBloc, RecipesState>(
      'filter by category reduces data',
      build: () => RecipesBloc(
        storageService: InMemoryRecipeStorageService(),
        refreshDelay: Duration.zero,
        sortDelay: Duration.zero,
      ),
      act: (bloc) async {
        bloc.add(RefreshRecipesEvent());
        await Future<void>.delayed(const Duration(milliseconds: 10));
        bloc.add(FilterByCategoryEvent('Салати'));
      },
      wait: const Duration(milliseconds: 20),
      skip: 2,
      expect: () => [
        isA<RecipesDataState>()
            .having((s) => s.selectedCategory, 'selectedCategory', 'Салати')
            .having((s) => s.data.every((r) => r.category == 'Салати'),
                'only salads', true),
      ],
    );

    blocTest<RecipesBloc, RecipesState>(
      'search by ingredient filters recipes',
      build: () => RecipesBloc(
        storageService: InMemoryRecipeStorageService(),
        refreshDelay: Duration.zero,
        sortDelay: Duration.zero,
      ),
      act: (bloc) async {
        bloc.add(RefreshRecipesEvent());
        await Future<void>.delayed(const Duration(milliseconds: 10));
        bloc.add(SearchRecipesEvent('пармезан'));
      },
      wait: const Duration(milliseconds: 20),
      skip: 2,
      expect: () => [
        isA<RecipesDataState>()
            .having((s) => s.data.isNotEmpty, 'has results', true)
            .having(
              (s) => s.data.every((r) => r.ingredients
                  .any((i) => i.toLowerCase().contains('пармезан'))),
              'matched ingredient',
              true,
            ),
      ],
    );

    blocTest<RecipesBloc, RecipesState>(
      'sort by name asc emits data',
      build: () => RecipesBloc(
        storageService: InMemoryRecipeStorageService(),
        refreshDelay: Duration.zero,
        sortDelay: Duration.zero,
      ),
      act: (bloc) async {
        bloc.add(RefreshRecipesEvent());
        await Future<void>.delayed(const Duration(milliseconds: 10));
        bloc.add(SortRecipesEvent(RecipeSortType.nameAsc));
      },
      wait: const Duration(milliseconds: 20),
      expect: () => [
        isA<RecipesLoadingState>(),
        isA<RecipesDataState>(),
        isA<RecipesLoadingState>(),
        isA<RecipesDataState>(),
      ],
    );

    blocTest<RecipesBloc, RecipesState>(
      'sort by name desc emits data',
      build: () => RecipesBloc(
        storageService: InMemoryRecipeStorageService(),
        refreshDelay: Duration.zero,
        sortDelay: Duration.zero,
      ),
      act: (bloc) async {
        bloc.add(RefreshRecipesEvent());
        await Future<void>.delayed(const Duration(milliseconds: 10));
        bloc.add(SortRecipesEvent(RecipeSortType.nameDesc));
      },
      wait: const Duration(milliseconds: 20),
      expect: () => [
        isA<RecipesLoadingState>(),
        isA<RecipesDataState>(),
        isA<RecipesLoadingState>(),
        isA<RecipesDataState>(),
      ],
    );

    blocTest<RecipesBloc, RecipesState>(
      'sort by rating emits data',
      build: () => RecipesBloc(
        storageService: InMemoryRecipeStorageService(),
        refreshDelay: Duration.zero,
        sortDelay: Duration.zero,
      ),
      act: (bloc) async {
        bloc.add(RefreshRecipesEvent());
        await Future<void>.delayed(const Duration(milliseconds: 10));
        bloc.add(SortRecipesEvent(RecipeSortType.ratingDesc));
      },
      wait: const Duration(milliseconds: 20),
      expect: () => [
        isA<RecipesLoadingState>(),
        isA<RecipesDataState>(),
        isA<RecipesLoadingState>(),
        isA<RecipesDataState>(),
      ],
    );

    blocTest<RecipesBloc, RecipesState>(
      'sort by calories emits data',
      build: () => RecipesBloc(
        storageService: InMemoryRecipeStorageService(),
        refreshDelay: Duration.zero,
        sortDelay: Duration.zero,
      ),
      act: (bloc) async {
        bloc.add(RefreshRecipesEvent());
        await Future<void>.delayed(const Duration(milliseconds: 10));
        bloc.add(SortRecipesEvent(RecipeSortType.caloriesAsc));
      },
      wait: const Duration(milliseconds: 20),
      expect: () => [
        isA<RecipesLoadingState>(),
        isA<RecipesDataState>(),
        isA<RecipesLoadingState>(),
        isA<RecipesDataState>(),
      ],
    );

    blocTest<RecipesBloc, RecipesState>(
      'sort by time emits data',
      build: () => RecipesBloc(
        storageService: InMemoryRecipeStorageService(),
        refreshDelay: Duration.zero,
        sortDelay: Duration.zero,
      ),
      act: (bloc) async {
        bloc.add(RefreshRecipesEvent());
        await Future<void>.delayed(const Duration(milliseconds: 10));
        bloc.add(SortRecipesEvent(RecipeSortType.timeAsc));
      },
      wait: const Duration(milliseconds: 20),
      expect: () => [
        isA<RecipesLoadingState>(),
        isA<RecipesDataState>(),
        isA<RecipesLoadingState>(),
        isA<RecipesDataState>(),
      ],
    );

    blocTest<RecipesBloc, RecipesState>(
      'update non-existent recipe emits no new state',
      build: () => RecipesBloc(
        storageService: InMemoryRecipeStorageService(),
        refreshDelay: Duration.zero,
        sortDelay: Duration.zero,
      ),
      act: (bloc) => bloc.add(UpdateRecipeEvent(testRecipe(id: 'missing'))),
      expect: () => <RecipesState>[],
    );

    blocTest<RecipesBloc, RecipesState>(
      'refresh error emits error state',
      build: () => RecipesBloc(
        storageService: ThrowingRecipeStorageService(),
        refreshDelay: Duration.zero,
        sortDelay: Duration.zero,
      ),
      act: (bloc) => bloc.add(RefreshRecipesEvent()),
      wait: const Duration(milliseconds: 20),
      expect: () => [
        isA<RecipesLoadingState>(),
        isA<RecipesErrorState>(),
      ],
    );
  });
}
