// lib/screens/recipe_list_screen.dart

import 'package:flutter/material.dart';
import '../models/recipe.dart';
import '../data/recipe_data.dart';
import '../widgets/recipe_card.dart';
import 'recipe_detail_screen.dart';

class RecipeListScreen extends StatelessWidget {
  const RecipeListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Công thức Nấu ăn',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.orange[700],
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.orange[700]!, Colors.orange[50]!],
            stops: const [0.0, 0.3],
          ),
        ),
        child: ListView.builder(
          padding: const EdgeInsets.only(top: 16, bottom: 16),
          itemCount: recipesList.length,
          itemBuilder: (context, index) {
            final recipe = recipesList[index];
            return RecipeCard(
              recipe: recipe,
              onTap: () {
                // Điều hướng đến màn hình chi tiết
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => RecipeDetailScreen(recipe: recipe),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
