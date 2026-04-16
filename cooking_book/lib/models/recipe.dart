// models/recipe.dart

class Recipe {
  final String id;
  final String name;
  final String category;
  final String time;
  final int calories;
  final double rating;
  final String emoji;
  final String? imageUrl;
  final String description;
  final List<String> ingredients;
  final List<String> steps;
  final String difficulty;
  final int servings;

  Recipe({
    required this.id,
    required this.name,
    required this.category,
    required this.time,
    required this.calories,
    required this.rating,
    required this.emoji,
    this.imageUrl,
    this.description = '',
    this.ingredients = const [],
    this.steps = const [],
    this.difficulty = 'Середня',
    this.servings = 4,
  });

  // Копіювання з можливістю зміни полів
  Recipe copyWith({
    String? id,
    String? name,
    String? category,
    String? time,
    int? calories,
    double? rating,
    String? emoji,
    String? imageUrl,
    String? description,
    List<String>? ingredients,
    List<String>? steps,
    String? difficulty,
    int? servings,
  }) {
    return Recipe(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      time: time ?? this.time,
      calories: calories ?? this.calories,
      rating: rating ?? this.rating,
      emoji: emoji ?? this.emoji,
      imageUrl: imageUrl ?? this.imageUrl,
      description: description ?? this.description,
      ingredients: ingredients ?? this.ingredients,
      steps: steps ?? this.steps,
      difficulty: difficulty ?? this.difficulty,
      servings: servings ?? this.servings,
    );
  }

  // Конвертація в JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'time': time,
      'calories': calories,
      'rating': rating,
      'emoji': emoji,
      'imageUrl': imageUrl,
      'description': description,
      'ingredients': ingredients,
      'steps': steps,
      'difficulty': difficulty,
      'servings': servings,
    };
  }

  // Створення з JSON
  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['id'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      time: json['time'] as String,
      calories: json['calories'] as int,
      rating: (json['rating'] as num).toDouble(),
      emoji: json['emoji'] as String,
      imageUrl: json['imageUrl'] as String?,
      description: json['description'] as String? ?? '',
      ingredients: (json['ingredients'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ?? [],
      steps: (json['steps'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ?? [],
      difficulty: json['difficulty'] as String? ?? 'Середня',
      servings: json['servings'] as int? ?? 4,
    );
  }
}