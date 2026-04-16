import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/recipes_bloc.dart';
import '../bloc/recipes_event.dart';
import '../constants/app_strings.dart';
import '../models/recipe.dart';

class EditRecipeScreen extends StatefulWidget {
  const EditRecipeScreen({
    super.key,
    required this.recipe,
  });

  final Recipe recipe;

  @override
  State<EditRecipeScreen> createState() => _EditRecipeScreenState();
}

class _EditRecipeScreenState extends State<EditRecipeScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _categoryController;
  late final TextEditingController _timeController;
  late final TextEditingController _caloriesController;
  late final TextEditingController _photoUrlController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _ingredientsController;
  late final TextEditingController _stepsController;
  late final TextEditingController _servingsController;

  late String _difficulty;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.recipe.name);
    _categoryController = TextEditingController(text: widget.recipe.category);
    _timeController = TextEditingController(text: widget.recipe.time);
    _caloriesController = TextEditingController(
      text: widget.recipe.calories.toString(),
    );
    _photoUrlController = TextEditingController(
      text: widget.recipe.imageUrl ?? '',
    );
    _descriptionController =
        TextEditingController(text: widget.recipe.description);
    _ingredientsController = TextEditingController(
      text: widget.recipe.ingredients.join('\n'),
    );
    _stepsController =
        TextEditingController(text: widget.recipe.steps.join('\n'));
    _servingsController = TextEditingController(
      text: widget.recipe.servings.toString(),
    );

    _difficulty = _initialDifficulty(widget.recipe.difficulty);
  }

  String _initialDifficulty(String value) {
    final normalized = value.toLowerCase();
    if (normalized.contains('easy') || normalized.contains('лег')) {
      return 'easy';
    }
    if (normalized.contains('hard') || normalized.contains('склад')) {
      return 'hard';
    }
    return 'medium';
  }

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

  void _updateRecipe() {
    final t = AppStrings.of(context);
    if (!_formKey.currentState!.validate()) return;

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

    final updated = widget.recipe.copyWith(
      name: _nameController.text.trim(),
      category: _categoryController.text.trim(),
      time: _timeController.text.trim(),
      calories: int.tryParse(_caloriesController.text.trim()) ?? 0,
        imageUrl: _photoUrlController.text.trim().isEmpty
          ? null
          : _photoUrlController.text.trim(),
      description: _descriptionController.text.trim(),
      ingredients: _ingredientsController.text
          .split('\n')
          .map((line) => line.trim())
          .where((line) => line.isNotEmpty)
          .toList(),
      steps: _stepsController.text
          .split('\n')
          .map((line) => line.trim())
          .where((line) => line.isNotEmpty)
          .toList(),
      difficulty: difficultyLabel,
      servings: int.tryParse(_servingsController.text.trim()) ?? 1,
    );

    context.read<RecipesBloc>().add(UpdateRecipeEvent(updated));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(t.recipeUpdatedSuccess)),
    );

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppStrings.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(t.editRecipeTitle)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                keyboardType: TextInputType.text,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(labelText: t.recipeNameLabel),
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
                decoration: InputDecoration(labelText: t.categoryLabel),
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
                decoration: InputDecoration(labelText: t.timeLabelInput),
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
                decoration: InputDecoration(labelText: t.caloriesLabelInput),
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
                decoration: InputDecoration(labelText: t.photoUrlLabel),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _difficulty,
                decoration: InputDecoration(labelText: t.difficultyLabel),
                items: [
                  DropdownMenuItem(
                      value: 'easy', child: Text(t.difficultyEasy)),
                  DropdownMenuItem(
                    value: 'medium',
                    child: Text(t.difficultyMedium),
                  ),
                  DropdownMenuItem(
                      value: 'hard', child: Text(t.difficultyHard)),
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
                decoration: InputDecoration(labelText: t.servingsInput),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _descriptionController,
                keyboardType: TextInputType.multiline,
                minLines: 2,
                maxLines: 4,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(labelText: t.descriptionLabel),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _ingredientsController,
                keyboardType: TextInputType.multiline,
                minLines: 3,
                maxLines: 7,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(labelText: t.ingredientsLabel),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _stepsController,
                keyboardType: TextInputType.multiline,
                minLines: 3,
                maxLines: 8,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(labelText: t.stepsLabel),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _updateRecipe,
                  icon: const Icon(Icons.save),
                  label: Text(t.updateRecipeButton),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
