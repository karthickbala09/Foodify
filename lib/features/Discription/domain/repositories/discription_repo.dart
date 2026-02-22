import 'package:vsflutter/features/Discription/domain/entities/discription_entity.dart';

abstract class MealRepository{
  Future<MealEntity> getMealDetail(String mealId);
}