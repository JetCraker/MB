import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/recipes_bloc.dart';
import '../bloc/recipes_event.dart';
import '../constants/app_strings.dart';
import '../models/recipe.dart';
import '../widgets/recipe_visual.dart';

class RecipeDetailScreen extends StatefulWidget {
  final Recipe recipe;

  const RecipeDetailScreen({
    super.key,
    required this.recipe,
  });

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> {
  final GlobalKey _descriptionSectionKey = GlobalKey();
  final GlobalKey _ingredientsSectionKey = GlobalKey();
  final GlobalKey _stepsSectionKey = GlobalKey();
  int _selectedSection = 0;

  Future<void> _scrollToSection(GlobalKey key, int sectionIndex) async {
    final context = key.currentContext;
    if (context == null) {
      return;
    }

    setState(() {
      _selectedSection = sectionIndex;
    });

    await Scrollable.ensureVisible(
      context,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOutCubic,
      alignment: 0.06,
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppStrings.of(context);
    final isFavorite =
        context.watch<RecipesBloc>().state.favoriteRecipeIds.contains(
              widget.recipe.id,
            );

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Розширюваний заголовок з емодзі
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: Colors.orange.shade500,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                widget.recipe.name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      offset: Offset(0, 1),
                      blurRadius: 3.0,
                      color: Colors.black26,
                    ),
                  ],
                ),
              ),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.orange.shade400,
                      Colors.red.shade400,
                    ],
                  ),
                ),
                child: Center(
                  child: RecipeVisual(
                    recipe: widget.recipe,
                    size: 180,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: isFavorite ? Colors.red : Colors.white,
                ),
                onPressed: () {
                  context
                      .read<RecipesBloc>()
                      .add(ToggleFavoriteEvent(widget.recipe.id));
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        !isFavorite
                            ? t.addedToFavorites
                            : t.removedFromFavorites,
                      ),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
              ),
            ],
          ),

          SliverPersistentHeader(
            pinned: true,
            delegate: _SectionTabsHeaderDelegate(
              child: _buildSectionTabs(),
            ),
          ),

          // Основна інформація
          SliverToBoxAdapter(
            child: Container(
              key: _descriptionSectionKey,
              color: Theme.of(context).colorScheme.surface,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Статистика
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatItem(
                        Icons.access_time,
                        t.timeLabel,
                        widget.recipe.time,
                        Colors.blue,
                      ),
                      _buildStatItem(
                        Icons.local_fire_department,
                        t.caloriesLabel,
                        '${widget.recipe.calories} ${t.kcal}',
                        Colors.orange,
                      ),
                      _buildStatItem(
                        Icons.restaurant,
                        t.servingsLabel,
                        '${widget.recipe.servings}',
                        Colors.green,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Divider(),
                  const SizedBox(height: 16),

                  // Категорія та складність
                  Row(
                    children: [
                      _buildChip(
                        Icons.category,
                        widget.recipe.category,
                        Colors.purple,
                      ),
                      const SizedBox(width: 8),
                      _buildChip(
                        Icons.bar_chart,
                        widget.recipe.difficulty,
                        _getDifficultyColor(widget.recipe.difficulty),
                      ),
                      const SizedBox(width: 8),
                      _buildChip(
                        Icons.star,
                        widget.recipe.rating.toString(),
                        Colors.amber,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Опис
                  if (widget.recipe.description.isNotEmpty) ...[
                    Text(
                      t.description,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.recipe.description,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade700,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: _buildIngredientsSection(),
          ),
          SliverToBoxAdapter(
            child: _buildStepsSection(),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTabs() {
    final t = AppStrings.of(context);

    return Container(
      color: Theme.of(context).colorScheme.surface,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _buildSectionChip(
              label: t.description,
              isSelected: _selectedSection == 0,
              onTap: () => _scrollToSection(_descriptionSectionKey, 0),
            ),
            const SizedBox(width: 8),
            _buildSectionChip(
              label: t.ingredientsTab,
              isSelected: _selectedSection == 1,
              onTap: () => _scrollToSection(_ingredientsSectionKey, 1),
            ),
            const SizedBox(width: 8),
            _buildSectionChip(
              label: t.cookingTab,
              isSelected: _selectedSection == 2,
              onTap: () => _scrollToSection(_stepsSectionKey, 2),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionChip({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => onTap(),
      selectedColor: Colors.orange.shade500,
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : Colors.grey.shade800,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildStatItem(
      IconData icon, String label, String value, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 28),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildChip(IconData icon, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIngredientsSection() {
    final t = AppStrings.of(context);

    final sectionTitle = Container(
      key: _ingredientsSectionKey,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Text(
        t.ingredientsTab,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );

    if (widget.recipe.ingredients.isEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          sectionTitle,
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Text(t.noIngredients),
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        sectionTitle,
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
          child: Column(
            children: List.generate(widget.recipe.ingredients.length, (index) {
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.orange.shade100,
                    child: Text(
                      '${index + 1}',
                      style: TextStyle(
                        color: Colors.orange.shade700,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  title: Text(
                    widget.recipe.ingredients[index],
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }

  Widget _buildStepsSection() {
    final t = AppStrings.of(context);

    final sectionTitle = Container(
      key: _stepsSectionKey,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        t.cookingTab,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );

    if (widget.recipe.steps.isEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          sectionTitle,
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            child: Text(t.noSteps),
          ),
        ],
      );
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          sectionTitle,
          ...List.generate(widget.recipe.steps.length, (index) {
            return Card(
              margin: const EdgeInsets.only(bottom: 16),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.orange.shade500,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              '${index + 1}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            '${t.step} ${index + 1}',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      widget.recipe.steps[index],
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade700,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty) {
      case 'Легка':
      case 'Easy':
        return Colors.green;
      case 'Середня':
      case 'Medium':
        return Colors.orange;
      case 'Складна':
      case 'Hard':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}

class _SectionTabsHeaderDelegate extends SliverPersistentHeaderDelegate {
  _SectionTabsHeaderDelegate({required this.child});

  final Widget child;

  @override
  double get minExtent => 56;

  @override
  double get maxExtent => 56;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return child;
  }

  @override
  bool shouldRebuild(covariant _SectionTabsHeaderDelegate oldDelegate) {
    return oldDelegate.child != child;
  }
}
