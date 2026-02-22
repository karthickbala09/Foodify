// To parse this JSON data, do
//
//     final filterCategory = filterCategoryFromJson(jsonString);

import 'dart:convert';

FilterCategory filterCategoryFromJson(String str) => FilterCategory.fromJson(json.decode(str));

String filterCategoryToJson(FilterCategory data) => json.encode(data.toJson());

class FilterCategory {
  List<Meal> meals;

  FilterCategory({
    required this.meals,
  });

  factory FilterCategory.fromJson(Map<String, dynamic> json) => FilterCategory(
    meals: List<Meal>.from(json["meals"].map((x) => Meal.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "meals": List<dynamic>.from(meals.map((x) => x.toJson())),
  };
}

class Meal {
  String strMeal;
  String strMealThumb;
  String idMeal;

  Meal({
    required this.strMeal,
    required this.strMealThumb,
    required this.idMeal,
  });

  factory Meal.fromJson(Map<String, dynamic> json) => Meal(
    strMeal: json["strMeal"],
    strMealThumb: json["strMealThumb"],
    idMeal: json["idMeal"],
  );

  Map<String, dynamic> toJson() => {
    "strMeal": strMeal,
    "strMealThumb": strMealThumb,
    "idMeal": idMeal,
  };
}
