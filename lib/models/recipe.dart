// lib/models/recipe.dart

class Recipe {
  final String id;
  final String title;
  final String imageUrl;
  final String shortDescription;
  final List<String> ingredients;
  final List<String> steps;
  final int cookingTime; // phút
  final String difficulty; // Dễ, Trung bình, Khó

  Recipe({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.shortDescription,
    required this.ingredients,
    required this.steps,
    required this.cookingTime,
    required this.difficulty,
  });
}
