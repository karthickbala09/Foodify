// data/models/meal_detail_model.dart

import 'package:vsflutter/features/Discription/domain/entities/discription_entity.dart';



class MealDetailModel extends MealEntity {

  MealDetailModel({
    required super.id,
    required super.name,
    required super.image,
    required super.ingredients,
    required super.steps,
  });

  factory MealDetailModel.fromJson(Map<String, dynamic> json) {
    final meal = json['meals'][0];

    List<String> ingredients = [];

    for (int i = 1; i <= 20; i++) {
      final ingredient = meal['strIngredient$i'];
      final measure = meal['strMeasure$i'];

      if (ingredient != null &&
          ingredient.toString().trim().isNotEmpty) {
        ingredients.add(
          '${measure ?? ''} ${ingredient}'.trim(),
        );
      }
    }

    List<String> steps = meal['strInstructions']
        .toString()
        .split('\r\n')
        .where((step) => step.trim().isNotEmpty)
        .toList();

    return MealDetailModel(
      id: meal['idMeal'] ?? '',
      name: meal['strMeal'] ?? '',
      image: meal['strMealThumb'] ?? '',
      ingredients: ingredients,
      steps: steps,
    );
  }
}