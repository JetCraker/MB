import 'package:flutter/material.dart';

import '../models/recipe.dart';

class RecipeVisual extends StatelessWidget {
  const RecipeVisual({
    super.key,
    required this.recipe,
    this.size = 48,
    this.borderRadius,
    this.fit = BoxFit.cover,
  });

  final Recipe recipe;
  final double size;
  final BorderRadius? borderRadius;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    if (recipe.imageUrl != null && recipe.imageUrl!.trim().isNotEmpty) {
      return ClipRRect(
        borderRadius: borderRadius ?? BorderRadius.circular(10),
        child: Image.network(
          recipe.imageUrl!,
          width: size,
          height: size,
          fit: fit,
          errorBuilder: (_, __, ___) {
            return _fallback(context);
          },
        ),
      );
    }

    return _fallback(context);
  }

  Widget _fallback(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: borderRadius ?? BorderRadius.circular(10),
      ),
      child: Text(
        recipe.emoji,
        style: TextStyle(fontSize: size * 0.6),
      ),
    );
  }
}
