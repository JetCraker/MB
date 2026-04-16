import 'package:cooking_book/models/recipe.dart';
import 'package:cooking_book/services/recipe_storage_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('RecipeStorageService', () {
    late RecipeStorageService storage;

    setUp(() {
      SharedPreferences.setMockInitialValues({});
      storage = RecipeStorageService();
    });

    test('saves and loads user recipes', () async {
      final recipes = [
        Recipe(
          id: 'u-10',
          name: 'Stored Recipe',
          category: 'Test',
          time: '20 min',
          calories: 200,
          rating: 3.5,
          emoji: '🍜',
        ),
      ];

      await storage.saveUserRecipes(recipes);
      final loaded = await storage.loadUserRecipes();

      expect(loaded.length, 1);
      expect(loaded.first.id, 'u-10');
      expect(loaded.first.name, 'Stored Recipe');
    });

    test('saves and loads favorite ids', () async {
      await storage.saveFavoriteRecipeIds({'1', '2'});
      final loaded = await storage.loadFavoriteRecipeIds();

      expect(loaded, containsAll(<String>{'1', '2'}));
    });
  });
}
