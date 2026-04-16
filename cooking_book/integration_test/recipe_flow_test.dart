import 'package:cooking_book/bloc/recipes_bloc.dart';
import 'package:cooking_book/constants/app_strings.dart';
import 'package:cooking_book/models/recipe.dart';
import 'package:cooking_book/screens/add_recipe_screen.dart';
import 'package:cooking_book/screens/favorites_screen.dart';
import 'package:cooking_book/screens/search_screen.dart';
import 'package:cooking_book/services/recipe_storage_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

class InMemoryRecipeStorageService extends RecipeStorageService {
  List<Recipe> _userRecipes = [];
  Set<String> _favoriteIds = <String>{};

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

class TestFlowApp extends StatefulWidget {
  const TestFlowApp({super.key});

  @override
  State<TestFlowApp> createState() => _TestFlowAppState();
}

class _TestFlowAppState extends State<TestFlowApp> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = const [
      SearchScreen(),
      AddRecipeScreen(),
      FavoritesScreen(),
    ];

    return Scaffold(
      body: pages[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (value) {
          setState(() {
            _index = value;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: 'Add'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
        ],
      ),
    );
  }
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  Future<RecipesBloc> pumpApp(WidgetTester tester) async {
    final bloc = RecipesBloc(
      storageService: InMemoryRecipeStorageService(),
      refreshDelay: Duration.zero,
      sortDelay: Duration.zero,
    );

    await tester.pumpWidget(
      BlocProvider.value(
        value: bloc,
        child: MaterialApp(
          localizationsDelegates: const [
            AppStrings.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppStrings.supportedLocales,
          home: const TestFlowApp(),
        ),
      ),
    );

    await tester.pumpAndSettle();
    return bloc;
  }

  Future<void> addRecipe(
    WidgetTester tester, {
    required String name,
    required String category,
  }) async {
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), name);
    await tester.enterText(find.byType(TextFormField).at(1), category);
    await tester.enterText(find.byType(TextFormField).at(2), '30 min');
    await tester.enterText(find.byType(TextFormField).at(3), '310');
    await tester.enterText(find.byType(TextFormField).at(7), 'Potato\nSalt');
    await tester.enterText(find.byType(TextFormField).at(8), 'Boil\nServe');

    await tester.ensureVisible(find.text('Save recipe'));
    await tester.tap(find.text('Save recipe'));
    await tester.pumpAndSettle();
  }

  testWidgets('tab navigation works', (tester) async {
    final bloc = await pumpApp(tester);

    expect(find.byType(SearchScreen), findsOneWidget);

    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();
    expect(find.byType(AddRecipeScreen), findsOneWidget);

    await tester.tap(find.text('Favorites'));
    await tester.pumpAndSettle();
    expect(find.byType(FavoritesScreen), findsOneWidget);

    await bloc.close();
  });

  testWidgets('search shows no results for unknown query', (tester) async {
    final bloc = await pumpApp(tester);

    await tester.enterText(find.byType(TextField).first, 'zzzz-no-match');
    await tester.pumpAndSettle();

    expect(find.text('No recipes found'), findsOneWidget);

    await bloc.close();
  });

  testWidgets('favorites is empty by default', (tester) async {
    final bloc = await pumpApp(tester);

    await tester.tap(find.text('Favorites'));
    await tester.pumpAndSettle();

    expect(find.text('No favorite recipes yet'), findsOneWidget);

    await bloc.close();
  });

  testWidgets('add recipe appears in search results', (tester) async {
    final bloc = await pumpApp(tester);

    await addRecipe(tester, name: 'Integration Soup', category: 'Soups');

    await tester.tap(find.text('Search'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Integration Soup');
    await tester.pumpAndSettle();

    expect(find.widgetWithText(ListTile, 'Integration Soup'), findsOneWidget);

    await bloc.close();
  });

  testWidgets('add, favorite, edit and delete user recipe flow',
      (tester) async {
    final bloc = await pumpApp(tester);

    await addRecipe(tester, name: 'Integration Soup', category: 'Soups');

    await tester.tap(find.text('Search'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, 'Integration Soup');
    await tester.pumpAndSettle();

    expect(find.widgetWithText(ListTile, 'Integration Soup'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.favorite_border).first);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Favorites'));
    await tester.pumpAndSettle();

    expect(find.widgetWithText(ListTile, 'Integration Soup'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.more_vert).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Edit'));
    await tester.pumpAndSettle();

    await tester.enterText(
        find.byType(TextFormField).at(0), 'Integration Soup Updated');
    await tester.ensureVisible(find.text('Update recipe'));
    await tester.tap(find.text('Update recipe'));
    await tester.pumpAndSettle();

    expect(
      find.widgetWithText(ListTile, 'Integration Soup Updated'),
      findsOneWidget,
    );

    await tester.tap(find.byIcon(Icons.more_vert).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    final confirmDelete = find.descendant(
      of: find.byType(AlertDialog),
      matching: find.text('Delete'),
    );
    await tester.tap(confirmDelete);
    await tester.pumpAndSettle();

    expect(find.text('Integration Soup Updated'), findsNothing);

    await bloc.close();
  });
}
