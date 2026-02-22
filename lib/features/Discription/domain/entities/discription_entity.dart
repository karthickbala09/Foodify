class MealEntity {
  final String id;
  final String name;
  final String image;
  final List<String> ingredients;
  final List<String> steps;

  MealEntity({
    required this.id,
    required this.name,
    required this.image,
    required this.ingredients,
    required this.steps,
  });
}