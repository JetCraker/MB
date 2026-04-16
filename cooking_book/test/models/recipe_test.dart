import 'package:cooking_book/models/recipe.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Recipe model', () {
    final recipe = Recipe(
      id: '1',
      name: 'Soup',
      category: 'Main',
      time: '30',
      calories: 200,
      rating: 4.2,
      emoji: '🍜',
      description: 'Desc',
      ingredients: const ['A', 'B'],
      steps: const ['S1'],
      difficulty: 'Medium',
      servings: 3,
    );

    test('copyWith updates selected fields', () {
      final updated = recipe.copyWith(name: 'Soup 2', calories: 250);

      expect(updated.name, 'Soup 2');
      expect(updated.calories, 250);
      expect(updated.id, recipe.id);
      expect(updated.ingredients, recipe.ingredients);
    });

    test('copyWith updates rating and calories explicitly', () {
      final updated = recipe.copyWith(calories: 333, rating: 4.9);

      expect(updated.calories, 333);
      expect(updated.rating, 4.9);
    });

    test('copyWith without args keeps original numeric fields', () {
      final unchanged = recipe.copyWith();

      expect(unchanged.calories, recipe.calories);
      expect(unchanged.rating, recipe.rating);
    });

    test('toJson/fromJson round trip', () {
      final json = recipe.toJson();
      final parsed = Recipe.fromJson(json);

      expect(parsed.id, recipe.id);
      expect(parsed.name, recipe.name);
      expect(parsed.ingredients.length, 2);
      expect(parsed.servings, 3);
    });

    test('fromJson applies defaults', () {
      final parsed = Recipe.fromJson({
        'id': '2',
        'name': 'Simple',
        'category': 'Any',
        'time': '10',
        'calories': 100,
        'rating': 3,
        'emoji': '🍽️',
      });

      expect(parsed.description, '');
      expect(parsed.ingredients, isEmpty);
      expect(parsed.steps, isEmpty);
      expect(parsed.difficulty, 'Середня');
      expect(parsed.servings, 4);
    });
  });
}
