import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/recipes_bloc.dart';
import '../bloc/recipes_event.dart';
import '../constants/app_strings.dart';
import '../models/recipe.dart';

class AddRecipeScreen extends StatefulWidget {
  const AddRecipeScreen({super.key});

  @override
  State<AddRecipeScreen> createState() => _AddRecipeScreenState();
}

class _AddRecipeScreenState extends State<AddRecipeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _categoryController = TextEditingController();
  final _timeController = TextEditingController();
  final _caloriesController = TextEditingController();
  final _photoUrlController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _ingredientsController = TextEditingController();
  final _stepsController = TextEditingController();
  final _servingsController = TextEditingController(text: '2');

  String _difficulty = 'medium';

  @override
  void dispose() {
    _nameController.dispose();
    _categoryController.dispose();
    _timeController.dispose();
    _caloriesController.dispose();
    _photoUrlController.dispose();
    _descriptionController.dispose();
    _ingredientsController.dispose();
    _stepsController.dispose();
    _servingsController.dispose();
    super.dispose();
  }

  void _saveRecipe() {
    final t = AppStrings.of(context);
    if (!_formKey.currentState!.validate()) return;

    final ingredients = _ingredientsController.text
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();

    final steps = _stepsController.text
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();

    String difficultyLabel;
    switch (_difficulty) {
      case 'easy':
        difficultyLabel = t.difficultyEasy;
        break;
      case 'hard':
        difficultyLabel = t.difficultyHard;
        break;
      default:
        difficultyLabel = t.difficultyMedium;
    }

    final recipe = Recipe(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: _nameController.text.trim(),
      category: _categoryController.text.trim(),
      time: _timeController.text.trim(),
      calories: int.tryParse(_caloriesController.text.trim()) ?? 0,
      rating: 0,
        emoji: '🍽️',
        imageUrl: _photoUrlController.text.trim().isEmpty
          ? null
          : _photoUrlController.text.trim(),
      description: _descriptionController.text.trim(),
      ingredients: ingredients,
      steps: steps,
      difficulty: difficultyLabel,
      servings: int.tryParse(_servingsController.text.trim()) ?? 1,
    );

    context.read<RecipesBloc>().add(AddRecipeEvent(recipe));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(t.recipeAddedSuccess)),
    );

    _formKey.currentState!.reset();
    _nameController.clear();
    _categoryController.clear();
    _timeController.clear();
    _caloriesController.clear();
    _photoUrlController.clear();
    _descriptionController.clear();
    _ingredientsController.clear();
    _stepsController.clear();
    _servingsController.text = '2';
    setState(() {
      _difficulty = 'medium';
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = AppStrings.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    InputDecoration fieldDecoration(String label, IconData icon) {
      return InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        filled: true,
        fillColor: colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            colorScheme.primaryContainer.withValues(alpha: 0.45),
            colorScheme.surface,
          ],
        ),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    colors: [
                      colorScheme.primary,
                      colorScheme.tertiary,
                    ],
                  ),
                ),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 26,
                      backgroundColor: Colors.white,
                      child: Text('🍲', style: TextStyle(fontSize: 22)),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            t.addRecipeTitle,
                            style: TextStyle(
                              color: colorScheme.onPrimary,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            t.addRecipeTitle,
                            style: TextStyle(
                              color: colorScheme.onPrimary.withValues(alpha: 0.9),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Card(
                elevation: 0,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _nameController,
                        keyboardType: TextInputType.text,
                        textCapitalization: TextCapitalization.sentences,
                        decoration: fieldDecoration(t.recipeNameLabel, Icons.menu_book),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return t.requiredField;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _categoryController,
                        keyboardType: TextInputType.text,
                        textCapitalization: TextCapitalization.sentences,
                        decoration: fieldDecoration(t.categoryLabel, Icons.category),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return t.requiredField;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _timeController,
                        keyboardType: TextInputType.text,
                        decoration: fieldDecoration(t.timeLabelInput, Icons.access_time),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return t.requiredField;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _caloriesController,
                        keyboardType: TextInputType.number,
                        decoration: fieldDecoration(t.caloriesLabelInput, Icons.local_fire_department),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return t.requiredField;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _photoUrlController,
                        keyboardType: TextInputType.text,
                        decoration: fieldDecoration(t.photoUrlLabel, Icons.image_outlined),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _descriptionController,
                        keyboardType: TextInputType.multiline,
                        minLines: 2,
                        maxLines: 4,
                        textCapitalization: TextCapitalization.sentences,
                        decoration: fieldDecoration(t.descriptionLabel, Icons.notes),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Card(
                elevation: 0,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    children: [
                      DropdownButtonFormField<String>(
                        initialValue: _difficulty,
                        decoration: fieldDecoration(t.difficultyLabel, Icons.bar_chart),
                        items: [
                          DropdownMenuItem(value: 'easy', child: Text(t.difficultyEasy)),
                          DropdownMenuItem(
                            value: 'medium',
                            child: Text(t.difficultyMedium),
                          ),
                          DropdownMenuItem(value: 'hard', child: Text(t.difficultyHard)),
                        ],
                        onChanged: (value) {
                          if (value == null) return;
                          setState(() {
                            _difficulty = value;
                          });
                        },
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _servingsController,
                        keyboardType: TextInputType.number,
                        decoration: fieldDecoration(t.servingsInput, Icons.people_outline),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Card(
                elevation: 0,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _ingredientsController,
                        keyboardType: TextInputType.multiline,
                        minLines: 3,
                        maxLines: 7,
                        textCapitalization: TextCapitalization.sentences,
                        decoration: fieldDecoration(t.ingredientsLabel, Icons.shopping_basket_outlined),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _stepsController,
                        keyboardType: TextInputType.multiline,
                        minLines: 3,
                        maxLines: 8,
                        textCapitalization: TextCapitalization.sentences,
                        decoration: fieldDecoration(t.stepsLabel, Icons.checklist),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: _saveRecipe,
                  icon: const Icon(Icons.save),
                  label: Text(t.saveRecipeButton),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
