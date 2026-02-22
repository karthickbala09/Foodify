class ApiConstants {
  static const String baseUrl =
      'https://www.themealdb.com/api/json/v1/1';

  static const String categories =
      '$baseUrl/categories.php';

  static String filterByCategory(String category) =>
      '$baseUrl/filter.php?c=$category';


  static String mealDetails(String mealId) =>
      '$baseUrl/lookup.php?i=$mealId';
}