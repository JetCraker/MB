import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/recipes_bloc.dart';
import '../bloc/recipes_event.dart';
import '../bloc/recipes_state.dart';
import '../constants/app_strings.dart';
import '../widgets/recipe_visual.dart';
import 'edit_recipe_screen.dart';
import 'recipe_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppStrings.of(context);

    return BlocBuilder<RecipesBloc, RecipesState>(
      builder: (context, state) {
        final favorites = state.allRecipes
            .where((recipe) => state.favoriteRecipeIds.contains(recipe.id))
            .toList();

        if (favorites.isEmpty) {
          return Center(child: Text(t.noFavorites));
        }

        return ListView.builder(
          itemCount: favorites.length,
          itemBuilder: (context, index) {
            final recipe = favorites[index];
            final isUserRecipe = state.userRecipeIds.contains(recipe.id);
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: ListTile(
                leading: RecipeVisual(recipe: recipe, size: 44),
                title: Text(recipe.name),
                subtitle: Text('${recipe.category} • ${recipe.time}'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: () {
                        context
                            .read<RecipesBloc>()
                            .add(ToggleFavoriteEvent(recipe.id));
                      },
                      icon: const Icon(Icons.favorite, color: Colors.red),
                    ),
                    if (isUserRecipe)
                      PopupMenuButton<String>(
                        onSelected: (value) async {
                          if (value == 'edit') {
                            await Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) =>
                                    EditRecipeScreen(recipe: recipe),
                              ),
                            );
                            if (!context.mounted) return;
                            return;
                          }

                          if (value == 'delete') {
                            final confirm = await showDialog<bool>(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: Text(t.confirmDeleteTitle),
                                content: Text(t.confirmDeleteMessage),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(context, false),
                                    child: Text(t.cancel),
                                  ),
                                  FilledButton(
                                    onPressed: () =>
                                        Navigator.pop(context, true),
                                    child: Text(t.delete),
                                  ),
                                ],
                              ),
                            );

                            if (!context.mounted) return;

                            if (confirm == true) {
                              context
                                  .read<RecipesBloc>()
                                  .add(DeleteRecipeEvent(recipe.id));
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(t.recipeDeletedSuccess)),
                              );
                            }
                          }
                        },
                        itemBuilder: (context) => [
                          PopupMenuItem(
                            value: 'edit',
                            child: Text(t.editRecipe),
                          ),
                          PopupMenuItem(
                            value: 'delete',
                            child: Text(t.deleteRecipe),
                          ),
                        ],
                      ),
                  ],
                ),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => RecipeDetailScreen(recipe: recipe),
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}
