import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/recipes_bloc.dart';
import '../bloc/recipes_event.dart';
import '../bloc/recipes_state.dart';
import '../constants/app_strings.dart';
import '../models/recipe.dart';
import '../widgets/recipe_visual.dart';
import 'recipe_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppStrings.of(context);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller: _searchController,
            keyboardType: TextInputType.text,
            textInputAction: TextInputAction.search,
            onChanged: (value) {
              setState(() {
                _query = value.trim().toLowerCase();
              });
            },
            decoration: InputDecoration(
              labelText: t.searchPageTitle,
              hintText: t.searchPageHint,
              border: const OutlineInputBorder(),
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _searchController.text.isEmpty
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _searchController.clear();
                        setState(() {
                          _query = '';
                        });
                      },
                    ),
            ),
          ),
        ),
        Expanded(
          child: BlocBuilder<RecipesBloc, RecipesState>(
            builder: (context, state) {
              final recipes = state.allRecipes.where((recipe) {
                if (_query.isEmpty) return true;
                return recipe.name.toLowerCase().contains(_query) ||
                    recipe.category.toLowerCase().contains(_query) ||
                    recipe.ingredients.any((ingredient) =>
                        ingredient.toLowerCase().contains(_query));
              }).toList();

              if (recipes.isEmpty) {
                return Center(child: Text(t.noRecipesFound));
              }

              return ListView.builder(
                itemCount: recipes.length,
                itemBuilder: (context, index) {
                  final recipe = recipes[index];
                  final isFavorite =
                      state.favoriteRecipeIds.contains(recipe.id);
                  return _SearchRecipeTile(
                    recipe: recipe,
                    isFavorite: isFavorite,
                    onFavoriteTap: () {
                      context
                          .read<RecipesBloc>()
                          .add(ToggleFavoriteEvent(recipe.id));
                    },
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

class _SearchRecipeTile extends StatelessWidget {
  const _SearchRecipeTile({
    required this.recipe,
    required this.isFavorite,
    required this.onFavoriteTap,
  });

  final Recipe recipe;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: RecipeVisual(recipe: recipe, size: 44),
      title: Text(recipe.name),
      subtitle: Text('${recipe.category} • ${recipe.time}'),
      trailing: IconButton(
        onPressed: onFavoriteTap,
        icon: Icon(
          isFavorite ? Icons.favorite : Icons.favorite_border,
          color: isFavorite ? Colors.red : null,
        ),
      ),
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => RecipeDetailScreen(recipe: recipe)),
        );
      },
    );
  }
}
