
import '../entities/category.dart';
import '../entities/releatedmeal.dart';

abstract class HomeRepository {

  Future<List<Category>> getCategories();

  Future<List<Meal>> getMealsByCategory(String category);

}
